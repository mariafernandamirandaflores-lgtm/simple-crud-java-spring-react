import axios from 'axios';

const serverBaseUrl = process.env.REACT_APP_API_URL || "http://localhost:8080";

const api = axios.create({
  baseURL: serverBaseUrl
});

export default api;
