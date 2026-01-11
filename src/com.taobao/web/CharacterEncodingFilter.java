package com.taobao.web;

import javax.servlet.*;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletRequestWrapper;
import java.io.IOException;
import java.io.UnsupportedEncodingException;
import java.net.URLDecoder;
import java.util.HashMap;
import java.util.Map;

public class CharacterEncodingFilter implements Filter {
    
    private String encoding = "UTF-8";
    
    @Override
    public void init(FilterConfig filterConfig) throws ServletException {
        String encodingParam = filterConfig.getInitParameter("encoding");
        if (encodingParam != null && !encodingParam.isEmpty()) {
            this.encoding = encodingParam;
        }
    }
    
    @Override
    public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain)
            throws IOException, ServletException {
        // 设置请求编码（对POST请求有效）
        request.setCharacterEncoding(encoding);
        // 设置响应编码
        response.setCharacterEncoding(encoding);
        response.setContentType("text/html;charset=" + encoding);
        
        // 如果是HTTP请求且是GET方法，需要手动处理URL参数编码
        if (request instanceof HttpServletRequest) {
            HttpServletRequest httpRequest = (HttpServletRequest) request;
            // GET请求需要特殊处理URL参数编码
            if ("GET".equalsIgnoreCase(httpRequest.getMethod())) {
                request = new EncodingRequestWrapper(httpRequest, encoding);
            }
        }
        
        // 继续执行过滤器链
        chain.doFilter(request, response);
    }
    
    @Override
    public void destroy() {
        // 清理资源（如果需要）
    }
    
    /**
     * 请求包装器，用于正确处理GET请求的URL参数编码
     */
    private static class EncodingRequestWrapper extends HttpServletRequestWrapper {
        private final String encoding;
        private Map<String, String[]> parameterMap;
        private boolean parsed = false;
        
        public EncodingRequestWrapper(HttpServletRequest request, String encoding) {
            super(request);
            this.encoding = encoding;
        }
        
        @Override
        public String getParameter(String name) {
            String[] values = getParameterValues(name);
            if (values != null && values.length > 0) {
                return values[0];
            }
            return null;
        }
        
        @Override
        public String[] getParameterValues(String name) {
            return getParameterMap().get(name);
        }
        
        @Override
        public Map<String, String[]> getParameterMap() {
            if (!parsed) {
                parseParameters();
                parsed = true;
            }
            return parameterMap;
        }
        
        /**
         * 解析查询字符串，正确处理UTF-8编码的中文参数
         */
        private void parseParameters() {
            parameterMap = new HashMap<>();
            String queryString = ((HttpServletRequest) getRequest()).getQueryString();
            if (queryString == null || queryString.isEmpty()) {
                // 如果没有查询字符串，使用原始参数映射（可能是POST请求或没有参数）
                parameterMap = new HashMap<>(super.getParameterMap());
                return;
            }
            
            try {
                // 按&分割参数
                String[] pairs = queryString.split("&");
                for (String pair : pairs) {
                    if (pair.isEmpty()) {
                        continue;
                    }
                    int idx = pair.indexOf('=');
                    String key;
                    String value = null;
                    
                    if (idx == -1) {
                        // 没有值的参数
                        key = URLDecoder.decode(pair, encoding);
                    } else {
                        // 有值的参数
                        key = URLDecoder.decode(pair.substring(0, idx), encoding);
                        value = URLDecoder.decode(pair.substring(idx + 1), encoding);
                    }
                    
                    // 处理同名参数（多选等情况）
                    if (parameterMap.containsKey(key)) {
                        String[] oldValues = parameterMap.get(key);
                        String[] newValues = new String[oldValues.length + 1];
                        System.arraycopy(oldValues, 0, newValues, 0, oldValues.length);
                        newValues[oldValues.length] = value;
                        parameterMap.put(key, newValues);
                    } else {
                        parameterMap.put(key, value != null ? new String[]{value} : new String[0]);
                    }
                }
            } catch (UnsupportedEncodingException e) {
                // 如果UTF-8不支持，使用原始参数（理论上不应该发生）
                e.printStackTrace();
                parameterMap = new HashMap<>(super.getParameterMap());
            }
        }
    }
}


