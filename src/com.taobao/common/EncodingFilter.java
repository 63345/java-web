package com.taobao.common;

import javax.servlet.*;
import java.io.IOException;

/**
 * 全局编码过滤器，确保请求与响应使用 UTF-8，解决 GET/POST 中文乱码问题。
 * 注意：此过滤器已禁用，使用web.xml中配置的CharacterEncodingFilter代替
 */
// @WebFilter("/*")  // 已禁用，使用web.xml中配置的CharacterEncodingFilter
public class EncodingFilter implements Filter {

    @Override
    public void init(FilterConfig filterConfig) throws ServletException {
        // 对于本工程，不需要额外初始化逻辑，留空即可
    }

    @Override
    public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain)
            throws IOException, ServletException {
        request.setCharacterEncoding("UTF-8");
        response.setCharacterEncoding("UTF-8");
        response.setContentType("text/html;charset=UTF-8");
        chain.doFilter(request, response);
    }

    @Override
    public void destroy() {
        // 无需释放资源，留空
    }
}

