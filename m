Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68050606A31A
	for <qemu-devel@archiver.kernel.org>; Thu, 10 Dec 2026 13:23:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=T44IHju8
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbe7D-00068G-4a; Thu, 10 Dec 2026 08:23:19 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <anthony.roberts@linaro.org>)
 id 1xbe7C-00067T-30
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 08:23:18 -0500
Received: from mail-wm1-x335.google.com ([2a00:1450:4864:20::335])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <anthony.roberts@linaro.org>)
 id 1xbe7A-0007sV-08
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 08:23:17 -0500
Received: by mail-wm1-x335.google.com with SMTP id
 5b1f17b1804b1-4bb69f5b161so14747005e9.0
 for <qemu-devel@nongnu.org>; Thu, 10 Dec 2026 05:23:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796908994; x=1797513794; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=lEs2OKKYjciOWT5mf3XoeZZfIHPKfCIyDI4Ffi3VXuo=;
 b=T44IHju8kIkMECpbB9gNW+zT+B03TwGm+NRCNlBh914uHq7fxz2R+vAr45ESrOjTBc
 JVkE/q6+RMNHOVvPDOXK0mFIrGU+8JFvZy0x5CqThjpWFbYO2HrobVPZUPQJHHRRmtOq
 tbzNV7ZuFumDUVfd+H7b3wGY+QfS15MnpXCVv4zR7uk/MXxP50bfiFFH6I0ARAR/mnec
 zNR7+AHnpEDtQhg2Heb/8GyLZWwJgAa3Q8kzlWR5ig3gOUNGnMFdNSBG9IkLGKWpodfj
 aAouE6a14MpQOn9RMj1x53Y4H3GvxpFgZv1RJHNUb2HFtf2gHER2JKGAzuweCF1xiSlV
 FIWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796908994; x=1797513794;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=lEs2OKKYjciOWT5mf3XoeZZfIHPKfCIyDI4Ffi3VXuo=;
 b=IWBg9QykZWqgUd3hLCX7FdctwIKQ2Gvutr08XWrWvhNCZ2HdkcK40MaNe3BRUbpiT3
 PpHfjhHNP/J/skPG+AtZkUZatG1TNEAUUL6G/3oskeQzYecwuNBhntKmojaTzY6igZDa
 JpNh/Q5ukSbahfzV0Gjo5NSwHkpyMKTdTvC+hBJCGKL+Jlm+TCQuo+8/YPMMP/Ce18oM
 xmd3JSfHeFSUvoIZk5wMXHiVd4ECBMpcsXOv9RK4nZFTHUwbq1kVj3xTn4Lk+V9VKCbo
 XwamdFawBV9zPQYd0RnP09h7bKcjV2zTMi9CorVdS2AfSJdsbnFDl8Fpyo7EFLzuQcSq
 jg7g==
X-Gm-Message-State: APuU4Z9Y0Ks2Crz2S0hAHMst2CrKz4vZjErjy00dpOp35hlqlVb3052q
 fxjafpEsRj3yWAwg1cuxeckVFkP1RHWgsH5XsXxuo5hFfAOnQu1MY4oTmPIFbGjitj0pjR0BOz8
 F70CY/oE=
X-Gm-Gg: AZFdTZfPToxmusDex6lh+H79tTn4V5jDb/YPMFRlQXE2En0ODc3ooJGpKOukBgQUtR5
 UH+fRiCgxjc7YzlNkbUVUEo3ZOeTKqxmhgPAtsffl1X4GYWOdHjrN31nuRSdYQsxaNfXNRRAbdP
 lrK9oGaWIFwMZYCWb3Xxah33+jR52wzgFJOvBDVemmk+X+K8PyjRFJnfRqYrdZJetHQWL+AGl7g
 iZrg9HMcMlk1NUFd6iIeXJ5cT41owxoUrFfCSmKXXHHggfKcSm4haDozeZSa08Io91zfpjEFHlJ
 U4IYZTzWhkEwicwk7tGPb+OtKxJ6KVlU2Ol+GD4p+Cv2sBUykjVxI0LJIUEeVOVIH/alaOOb+r5
 c7krwJxxtpyaKqYMyORzGr2XeHygtOz4tuNYTLxZ/21PPRV/UXea29RGWiMfNTSyvI/SBLFRTN6
 ap4GivRZBiOYS9ikITTFoTob/IGAcC7VKlcZogXDcVi1H5rRIV5VZLmSNbUoh9oDcO0W0um1SML
 jA4TQyaVzIfwpK4S/WMMlmMVCnl57pbd3w9e5InWcFXYkfbFl6xfojgY4teGbJ/ZWrVG6z+r4Sb
 IpcjZqKKRsryQxbspcX8QhVhu41dvYWJ5JRN/gthJcYcp3uR4Wo471WfPL+7JJY=
X-Received: by 2002:a05:600c:a316:b0:49f:e8bf:8f9b with SMTP id
 5b1f17b1804b1-4bc0ecc4d55mr86435485e9.4.1796908993868; 
 Thu, 10 Dec 2026 05:23:13 -0800 (PST)
Received: from ANTHONY-T14S ([2a02:6da0:45:960:a015:5e3:c76a:65e0])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc1ad3975asm43720815e9.3.2026.12.10.05.23.12
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 05:23:13 -0800 (PST)
From: Anthony Roberts <anthony.roberts@linaro.org>
To: qemu-devel@nongnu.org
Cc: alex.bennee@linaro.org, Matheus Ferst <matheus.ferst@eldorado.org.br>,
 Anthony Roberts <anthony.roberts@linaro.org>,
 Jason Wang <jasowangio@gmail.com>, Stefan Weil <sw@weilnetz.de>
Subject: [PATCH] net/tap-win32.c: fix segmentation faults when multiple
 -netdev tap are used
Date: Thu, 10 Dec 2026 13:21:31 +0000
Message-ID: <20261210132238.1208-1-anthony.roberts@linaro.org>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::335;
 envelope-from=anthony.roberts@linaro.org; helo=mail-wm1-x335.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: qemu-devel@nongnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: qemu development <qemu-devel.nongnu.org>
List-Archive: <https://lists.nongnu.org/archive/html/qemu-devel>
List-Post: <mailto:qemu-devel@nongnu.org>
List-Help: <mailto:qemu-devel-request@nongnu.org?subject=help>
List-Subscribe: <https://lists.nongnu.org/mailman/listinfo/qemu-devel>,
 <mailto:qemu-devel-request@nongnu.org?subject=subscribe>
Sender: qemu-devel-bounces+qemu-devel=archiver.kernel.org@nongnu.org
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Matheus Ferst <matheus.ferst@eldorado.org.br>

The static declaration of tap_overlapped does not work when multiple
"-netdev tap" are used, tap_win32_overlapped_init will be called with
the same struct but a different handler, and the already running thread
with tap_win32_thread_entry will have the semaphores and free lists
changed under its feet.

Make tap_win32_overlapped_t a member of TAPState to be allocated with
qemu_new_net_client, and move out the tap_win32_overlapped_init and
CreateThread calls from tap_win32_open to tap_win32_init.

Resolves: qemu-project/qemu#3314
Signed-off-by: Matheus Ferst <matheus.ferst@eldorado.org.br>
Reviewed-by: Anthony Roberts <anthony.roberts@linaro.org>
---
This is a rebase of the original patch, which had no response.
(20260313194849.859579-1-matheus.ferst@eldorado.org.br)

I have now reviewed/tested this as far as there is no longer a crash.

I have not verified the virtio-net-device issue as detailed below,
but I suspect that it is a different bug to this one.

Original message from author:

I'm no longer seeing the segfaults with this patch, but I only have
connectivity when using the e1000 or virtio-net-pci devices. With
virtio-net-device (as shown in the issue with aarch64) I cannot ping
anything when two interfaces are used. I'm not sure if it's a problem
with this patch or a different problem, since it works with the other
devices.
---

 net/tap-win32.c | 47 +++++++++++++++++++++--------------------------
 1 file changed, 21 insertions(+), 26 deletions(-)

diff --git a/net/tap-win32.c b/net/tap-win32.c
index 2fccfdbaac..60c334556f 100644
--- a/net/tap-win32.c
+++ b/net/tap-win32.c
@@ -114,8 +114,6 @@ typedef struct tap_win32_overlapped {
     tun_buffer_t* output_queue_back;
 } tap_win32_overlapped_t;
 
-static tap_win32_overlapped_t tap_overlapped;
-
 static tun_buffer_t* get_buffer_from_free_list(tap_win32_overlapped_t* const overlapped)
 {
     tun_buffer_t* buffer = NULL;
@@ -589,8 +587,7 @@ static void tap_win32_free_buffer(tap_win32_overlapped_t *overlapped,
     put_buffer_on_free_list(overlapped, buffer);
 }
 
-static int tap_win32_open(tap_win32_overlapped_t **phandle,
-                          const char *preferred_name)
+static HANDLE tap_win32_open(const char *preferred_name)
 {
     g_autofree char *device_path = NULL;
     char device_guid[0x100];
@@ -604,7 +601,6 @@ static int tap_win32_open(tap_win32_overlapped_t **phandle,
         unsigned long debug;
     } version;
     DWORD version_len;
-    DWORD idThread;
 
     if (preferred_name != NULL) {
         snprintf(name_buffer, sizeof(name_buffer), "%s", preferred_name);
@@ -612,7 +608,7 @@ static int tap_win32_open(tap_win32_overlapped_t **phandle,
 
     rc = get_device_guid(device_guid, sizeof(device_guid), name_buffer, sizeof(name_buffer));
     if (rc)
-        return -1;
+        return INVALID_HANDLE_VALUE;
 
     device_path = g_strdup_printf("%s%s%s",
               USERMODEDEVICEDIR,
@@ -629,7 +625,7 @@ static int tap_win32_open(tap_win32_overlapped_t **phandle,
         0 );
 
     if (handle == INVALID_HANDLE_VALUE) {
-        return -1;
+        return INVALID_HANDLE_VALUE;
     }
 
     bret = DeviceIoControl(handle, TAP_IOCTL_GET_VERSION,
@@ -638,34 +634,28 @@ static int tap_win32_open(tap_win32_overlapped_t **phandle,
 
     if (bret == FALSE) {
         CloseHandle(handle);
-        return -1;
+        return INVALID_HANDLE_VALUE;
     }
 
     if (!tap_win32_set_status(handle, TRUE)) {
-        return -1;
+        return INVALID_HANDLE_VALUE;
     }
 
-    tap_win32_overlapped_init(&tap_overlapped, handle);
-
-    *phandle = &tap_overlapped;
-
-    CreateThread(NULL, 0, tap_win32_thread_entry,
-                 (LPVOID)&tap_overlapped, 0, &idThread);
-    return 0;
+    return handle;
 }
 
 /********************************************/
 
  typedef struct TAPState {
      NetClientState nc;
-     tap_win32_overlapped_t *handle;
+     tap_win32_overlapped_t tap_overlapped;
  } TAPState;
 
 static void tap_cleanup(NetClientState *nc)
 {
     TAPState *s = DO_UPCAST(TAPState, nc, nc);
 
-    qemu_del_wait_object(s->handle->tap_semaphore, NULL, NULL);
+    qemu_del_wait_object(s->tap_overlapped.tap_semaphore, NULL, NULL);
 
     /* FIXME: need to kill thread and close file handle:
        tap_win32_close(s);
@@ -676,7 +666,7 @@ static ssize_t tap_receive(NetClientState *nc, const uint8_t *buf, size_t size)
 {
     TAPState *s = DO_UPCAST(TAPState, nc, nc);
 
-    return tap_win32_write(s->handle, buf, size);
+    return tap_win32_write(&s->tap_overlapped, buf, size);
 }
 
 static void tap_win32_send(void *opaque)
@@ -686,10 +676,10 @@ static void tap_win32_send(void *opaque)
     int max_size = 4096;
     int size;
 
-    size = tap_win32_read(s->handle, &buf, max_size);
+    size = tap_win32_read(&s->tap_overlapped, &buf, max_size);
     if (size > 0) {
         qemu_send_packet(&s->nc, buf, size);
-        tap_win32_free_buffer(s->handle, buf);
+        tap_win32_free_buffer(&s->tap_overlapped, buf);
     }
 }
 
@@ -705,9 +695,11 @@ static int tap_win32_init(NetClientState *peer, const char *model,
 {
     NetClientState *nc;
     TAPState *s;
-    tap_win32_overlapped_t *handle;
+    HANDLE handle;
+    DWORD idThread;
 
-    if (tap_win32_open(&handle, ifname) < 0) {
+    handle = tap_win32_open(ifname);
+    if (handle == INVALID_HANDLE_VALUE) {
         printf("tap: Could not open '%s'\n", ifname);
         return -1;
     }
@@ -716,11 +708,14 @@ static int tap_win32_init(NetClientState *peer, const char *model,
 
     s = DO_UPCAST(TAPState, nc, nc);
 
-    qemu_set_info_str(&s->nc, "tap: ifname=%s", ifname);
+    tap_win32_overlapped_init(&s->tap_overlapped, handle);
+
+    CreateThread(NULL, 0, tap_win32_thread_entry,
+                 (LPVOID)&s->tap_overlapped, 0, &idThread);
 
-    s->handle = handle;
+    qemu_set_info_str(&s->nc, "tap: ifname=%s", ifname);
 
-    qemu_add_wait_object(s->handle->tap_semaphore, tap_win32_send, s);
+    qemu_add_wait_object(s->tap_overlapped.tap_semaphore, tap_win32_send, s);
 
     return 0;
 }
-- 
2.53.0


