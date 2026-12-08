<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@taglib prefix="t" tagdir="/WEB-INF/tags" %>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<t:pageTemplate pageTitle="Edit User">
  <h1>Edit User</h1>
  <form data-bs-validate novalidate method="POST" action="${pageContext.request.contextPath}/EditUser">
    <div class="row">
      <div class="md:col-6 mb-3">
        <label for="username" class="form-label">Username</label>
        <input type="text" class="form-control" id="username" name="username" placeholder="" value="${user.username}" required>
        <div class="invalid-feedback">
          Username is required.
        </div>
      </div>
    </div>
    <div class="row">
      <div class="md:col-6 mb-3">
        <label for="email" class="form-label">Email</label>
        <input type="email" class="form-control" id="email" name="email" placeholder="" value="${user.email}" required>
        <div class="invalid-feedback">
          Email is required.
        </div>
      </div>
    </div>
    <div class="row">
      <div class="md:col-6 mb-3">
        <label for="password" class="form-label">Password</label>
        <input type="password" class="form-control" id="password" name="password" placeholder="Leave empty to keep the current password" value="">
      </div>
    </div>
    <div class="row">
      <div class="md:col-6 mb-3">
        <label for="user_groups" class="form-label">Groups</label>
        <select class="form-control" id="user_groups" name="user_groups" multiple>
          <c:forEach var="user_group" items="${userGroups}" varStatus="status">
            <option value="${user_group}" ${groupsOfUser.contains(user_group) ? 'selected' : ''}>${user_group}</option>
          </c:forEach>
        </select>
      </div>
    </div>
    <hr class="mb-4">
    <input type="hidden" name="user_id" value="${user.id}" />
    <button class="btn-solid theme-primary btn-lg" type="submit">Save</button>
  </form>
</t:pageTemplate>
