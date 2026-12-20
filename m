Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF030606A31A
	for <qemu-devel@archiver.kernel.org>; Sun, 20 Dec 2026 05:25:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D8KDX3CU
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xf9Q4-0002sC-T1; Sun, 20 Dec 2026 00:25:16 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <takano32@gmail.com>)
 id 1xf9Pz-0002qk-6a
 for qemu-devel@nongnu.org; Sun, 20 Dec 2026 00:25:11 -0500
Received: from mail-pf1-x431.google.com ([2607:f8b0:4864:20::431])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <takano32@gmail.com>)
 id 1xf9Px-0006ff-Gm
 for qemu-devel@nongnu.org; Sun, 20 Dec 2026 00:25:10 -0500
Received: by mail-pf1-x431.google.com with SMTP id
 d2e1a72fcca58-8e0bcaeed37so2218283b3a.0
 for <qemu-devel@nongnu.org>; Sat, 19 Dec 2026 21:25:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797744308; x=1798349108; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=AgHG1pJ/Iy9EXpdBbRa8xNbJr/KeXI9/T/WkHX2NRV4=;
 b=D8KDX3CUpQuS4TBj5tYCUD5zAh+GufaB6tCqrxt4XsSxp3VqbZeZWUNhpLs3XWQrQI
 fibMT9YFsLF/01BUgydVliBoeBC9oiqh9CnM35Cu8z7wPT2OHmlk1fEcoAh5/KrzexFG
 RNmjawAfdws8htVCon73ObZm03GuZF+COchd9Gd8UFAl2UJsz982tomH5dFrptIkmRx9
 QZ8J2rt79tjFBDtzYtMaePnnXJSuo3ZQSEWrnyPZxZVOliwUBcLpSH/k/VkziaUu/13B
 7bqYzfOTMBQW6XZAJPYoG8O6msdorET2O5IHBHWdn0ea3OM6w9w1DlfgrqnkSglm1KVO
 TO+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797744308; x=1798349108;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=AgHG1pJ/Iy9EXpdBbRa8xNbJr/KeXI9/T/WkHX2NRV4=;
 b=bfT3voAdT/ATIcQlhKVN3Iq9tJwNACCmya2Ua0vuh6RkhqdigmTiRF5fkbE779IYE8
 5yDfQ2hlh9p3tT1PQIheW2MrX81PVBiw8nyYBs5/RUd9T4gCDu13CAKhagTGfo2MXZc2
 LVHbMTg6nPLkHh4CdBVi/TAwE6Qovw+5bxuhlG1yz6bRun5+XmImA4oYDKlNNG4gHBSG
 j92iXv0NCxlJzPEG5Y/5wPJGuxMMTe9BLqAe9RiU+wlXYM1nEXkGhN40X7ElJV3pwTHN
 ugcaakuSuSwhwHXAk8MweCFzPAgUe+ps76wcbFztg3PV3DlpCBpTAFjK53FM8SpJVwdD
 twjg==
X-Gm-Message-State: AB4q+uH+s4uAjR2cvI92phlHzbJ0mJnr+vCL4T5HtB9c/gOioLdw+PIk
 N1YM0WPGOlcnuQ9f04EAfycwX/J8gab1+TE/6zqthI5jmJqgnREuu9IkmyL1/Szv
X-Gm-Gg: AZFdTZfwEGxsbCSLP2umntWY9M+q9+NUb1GeKAzeIJD7myuJAYriVnFWJlNzaA7dMbQ
 +SzsFRdKE6pS817PNuwqGCDSKB7sNOUZZ1TtjsbJMwZun/Fy+x3kbX7c/XWQql+ZAbS1huLUKE6
 EljT40lFwYtHEK7Nj6uVZ398BlEgkRf2La8w92sHKbGJ+v09thpsZPNIIAL2sDBCFD+OlXnvW79
 ZSNVMH3WkK2MvVtfFFwccNmI5lfWshK+1ZIQHUuGVKe7KtRVUbpQKcdku08xb5u5ffb9SmzIacx
 mhmjm0duE2iHX7H0s9EgkJUOYQLZT3QBjNaerThr+yETokFSdjoacecwf7WVkP+wOpMRFmBTD5V
 Ys9pXwbD+gR/+876RIrMJd6NyybEgyRwiEBoHF7aZg19M+NL4J7lV0JAAlAfq6AwEPmLXI+PUI6
 4Zlmf68cJXyqcyiKAU9UWHF7UEN5zqYx8QG1Kvr7RNBM5Sf05T61f3aOq4eIIQt41qX/7GY8M5R
 yHcByZdPvKFSkw0tZK3DAaaHYh2SVp4ANb421RHSSZZDJtr9KUUIOHa6PoeMEGQ1tTA4bOlfv3Q
 jDrqC4yZZo83mnMViQ9LuuL17AIcrfbFAJYURf6MTA==
X-Received: by 2002:a17:90b:4c8e:b0:3b9:ba40:2815 with SMTP id
 98e67ed59e1d1-3b9ba402881mr2518848a91.53.1797744308043; 
 Sat, 19 Dec 2026 21:25:08 -0800 (PST)
Received: from a1-free ([2603:c021:8021:f000:0:1865:8c38:18fc])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b9c41db686sm3616504a91.10.2026.12.19.21.25.06
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 19 Dec 2026 21:25:07 -0800 (PST)
From: TAKANO Mitsuhiro <takano32@gmail.com>
To: qemu-devel@nongnu.org
Cc: TAKANO Mitsuhiro <takano32@gmail.com>, Laurent Vivier <laurent@vivier.eu>,
 Helge Deller <deller@gmx.de>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 =?UTF-8?q?Alex=20Benn=C3=A9e?= <alex.bennee@linaro.org>
Subject: [PATCH 2/3] linux-user: limit msg_namelen to a sockaddr_storage in
 sendmsg/recvmsg
Date: Sun, 20 Dec 2026 14:25:00 +0900
Message-ID: <20261220052502.92501-3-takano32@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261220052502.92501-1-takano32@gmail.com>
References: <20261220052502.92501-1-takano32@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::431;
 envelope-from=takano32@gmail.com; helo=mail-pf1-x431.google.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001,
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

do_sendrecvmsg_locked() allocates msg_namelen bytes on the stack, so
a large msg_namelen crashes QEMU.  The kernel returns EINVAL for a
negative length and otherwise cuts it down to the size of struct
sockaddr_storage in __copy_msghdr(); do the same.

AI-used-for: code, tests
Signed-off-by: TAKANO Mitsuhiro <takano32@gmail.com>
---
 linux-user/syscall.c                         |  7 +++++++
 tests/tcg/multiarch/linux/linux-socket-len.c | 22 ++++++++++++++++++++
 2 files changed, 29 insertions(+)

diff --git a/linux-user/syscall.c b/linux-user/syscall.c
index 48af15e27c5..c6315f337aa 100644
--- a/linux-user/syscall.c
+++ b/linux-user/syscall.c
@@ -3348,6 +3348,13 @@ static abi_long do_sendrecvmsg_locked(int fd, struct target_msghdr *msgp,
 
     if (msgp->msg_name) {
         msg.msg_namelen = tswap32(msgp->msg_namelen);
+        if ((int)msg.msg_namelen < 0) {
+            ret = -TARGET_EINVAL;
+            goto out2;
+        }
+        /* Like the kernel, ignore any bytes past a sockaddr_storage. */
+        msg.msg_namelen = MIN(msg.msg_namelen,
+                              sizeof(struct sockaddr_storage));
         msg.msg_name = alloca(msg.msg_namelen+1);
         ret = target_to_host_sockaddr(fd, msg.msg_name,
                                       tswapal(msgp->msg_name),
diff --git a/tests/tcg/multiarch/linux/linux-socket-len.c b/tests/tcg/multiarch/linux/linux-socket-len.c
index adf065bac6e..fac934ff4c4 100644
--- a/tests/tcg/multiarch/linux/linux-socket-len.c
+++ b/tests/tcg/multiarch/linux/linux-socket-len.c
@@ -28,12 +28,34 @@ static void test_addr_len(int fd)
     assert(errno == EINVAL);
 }
 
+static void test_msg_namelen(int fd)
+{
+    struct sockaddr_un addr;
+    struct iovec iov = { .iov_base = "x", .iov_len = 1 };
+    struct msghdr msg = {
+        .msg_name = &addr,
+        .msg_namelen = BIG_LEN,
+        .msg_iov = &iov,
+        .msg_iovlen = 1,
+    };
+
+    /*
+     * The kernel cuts the length down to a sockaddr_storage, which is
+     * still too long for a sockaddr_un.
+     */
+    memset(&addr, 0, sizeof(addr));
+    addr.sun_family = AF_UNIX;
+    assert(sendmsg(fd, &msg, MSG_DONTWAIT) == -1);
+    assert(errno == EINVAL);
+}
+
 int main(void)
 {
     int sv[2];
 
     assert(socketpair(AF_UNIX, SOCK_DGRAM, 0, sv) == 0);
     test_addr_len(sv[0]);
+    test_msg_namelen(sv[0]);
     close(sv[0]);
     close(sv[1]);
     return EXIT_SUCCESS;
-- 
2.53.0


