Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DCA7606A31A
	for <qemu-devel@archiver.kernel.org>; Mon, 21 Dec 2026 14:41:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=LYFLI+Ke;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=WV+kcxLw
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfea9-0003Sd-Se; Mon, 21 Dec 2026 09:41:45 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <leonardi@redhat.com>)
 id 1xfea7-0003Rs-Qg
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 09:41:43 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <leonardi@redhat.com>)
 id 1xfea6-0001vZ-5S
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 09:41:43 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797864101;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=yib4k7SDihYgGihGW9eDTYSURIx/OVu//3Ap222YxA0=;
 b=LYFLI+KeuJuzOX6a/WyTYnD6ap1ihWCf3VZcKb0EbmrM4Ds0KNqNA7BSOhY/o/LlGSJjuu
 oATBlXpdFW4wsnxDoWYn/M3ridzmDExOojZ5Fg5av1ZSCTD97xh5PN5HFd0lU2Ft2XDvLd
 ayzdjaMECgQgHP+R5C+rveHERjip1AI=
Received: from mail-wr1-f70.google.com (mail-wr1-f70.google.com
 [209.85.221.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-130-OI3tY-TVN5OyXnVew_JPKA-1; Mon, 21 Dec 2026 14:41:39 +0000
X-MC-Unique: OI3tY-TVN5OyXnVew_JPKA-1
X-Mimecast-MFC-AGG-ID: OI3tY-TVN5OyXnVew_JPKA_1797864098
Received: by mail-wr1-f70.google.com with SMTP id
 ffacd0b85a97d-490c1867460so2648926f8f.2
 for <qemu-devel@nongnu.org>; Mon, 21 Dec 2026 06:41:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1797864098; x=1798468898; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=yib4k7SDihYgGihGW9eDTYSURIx/OVu//3Ap222YxA0=;
 b=WV+kcxLwMRXegpgM1o8KDh1qzCzGD2Xn2xEAhuO2tNXT4cuUAcYB2uHhrwihtBfkPb
 U5MdjdAa3oOqf4rM5iBL7ySgZjSWsR+6l3zbZrk3maETB6OsC01F3AVOTiglUM2aHO/u
 BQTyuTzfUYrosy/Ev9g5jWlSG7c9s7l33Jc3sXWrECSz/b3RdEfUlZYUaZYVz1w+hSrw
 bCqeS0M/l584YgLNf0O2UfERfUe1KIpwWQEhRl8D1aotXWdAGEyx4jYTjsAgooWBVVJJ
 xXn48555incnVdY69nu/EZ/SEsDkg4gGrr+B2yvaO0OGaBphK+4YiqRDM+Rzmu+9MXUA
 wlGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797864098; x=1798468898;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=yib4k7SDihYgGihGW9eDTYSURIx/OVu//3Ap222YxA0=;
 b=GEDXmz4vAncPNIpStxBUayk4HWrG7JWldO7Q3xeEuHrNQvQUBHjvVt3noAiYFhDBMB
 ZXJ03eZ80mqZG44ULpk1rxJ9YdtPlt3xswAeI6dDWsg3k9szJQ5X20C3Obosm/kfbgOT
 IWxk6I7jJVssS7h/irs+WpX1/KFZvRbt9TIRFaQsaBw58CKy9h/NtpX4UI7RZ58xqFpA
 fK+iSQfM/HkAmbjqRLBALQfa+hXEuYd+KL1PIcfCPGdTrkznYqV79q2qdYIW71HyRMjB
 XNvpSh7nCrwtduBiq1DF2kFEN06S56BM2WY5Ve4BbB3NY8AlDZxu8OOaqNmmYA+KyxC1
 m1Qw==
X-Gm-Message-State: AB4q+uH5wxZ8zJapCuc/LMbsXtRzkRgieBaVG5FWa0DIrGWKnmLHvlwy
 Pdby/uVagy9pqowNa4g9t4zt5hr8x2CnjTJK4+PmIXcwYbOtqGME4ZaJvusX6umXQImxblFPvN1
 0xg71+TMyXgHqzJ3rNNAHeTuoyk2nmvYzOBcA5ZlF5nsSEhlbDDnB15to
X-Gm-Gg: AZFdTZd14EX0+Z6iOj889XiEqr6up5rmy4asHXgKdoLR0s1BFZHrDJq/fwtv8Y3BTbO
 1sUPZLeDwRuF0kqnCWZ4VAsZG2M0+MYPp8xY+7bsJxRmtV5613t382CLJ+vplginfwTOX0Esl71
 DnzzcmH5o4Xs6D2EYBbzqjNPQyD3dmPyedezZ+d8dnkC3vVhjbH4Fpip0VIJxA8imQboz+2hHcS
 yDLYZs2kdtC/6fzTsBzAWQAAwKRQwbSIbfZv+uC7WMpO4NeOFTG9V7KQ7ODcWCd3QT6zSCJjMUH
 yviPA4Hs+4dcBqGmJytkGw6H39fwZHuxSg71LcxgzO1+/K7n+WZ0trQTMzRn7lnSXymJG8z63yn
 INkdRGf8dY4hlQdA6JS2I+xOvU6X6MyIB2OO+AJgE4jtXKm86VR3bS2EoK6eXS4rU6K4uMagJy1
 +DNvnygU4Qx9+RYfs4Lx3n6/Z67fYuzy1JUhMCz6kYMRlHwgdpkHje
X-Received: by 2002:a5d:5f84:0:b0:4ef:82e:c82a with SMTP id
 ffacd0b85a97d-4ef082ec959mr12023794f8f.15.1797864098076; 
 Mon, 21 Dec 2026 06:41:38 -0800 (PST)
X-Received: by 2002:a5d:5f84:0:b0:4ef:82e:c82a with SMTP id
 ffacd0b85a97d-4ef082ec959mr12023774f8f.15.1797864097753; 
 Mon, 21 Dec 2026 06:41:37 -0800 (PST)
Received: from lleonard-thinkpadx1carbongen13.rmtit.csb ([176.206.11.90])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4efdad7d8bcsm7292055f8f.32.2026.12.21.06.41.36
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 06:41:37 -0800 (PST)
From: Luigi Leonardi <leonardi@redhat.com>
Date: Mon, 21 Dec 2026 15:41:33 +0100
Subject: [PATCH 1/2] igvm: free header data buffers in qigvm_page_attrs_equal()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261221-igvm_leaks-v1-1-8602fee567ad@redhat.com>
References: <20261221-igvm_leaks-v1-0-8602fee567ad@redhat.com>
In-Reply-To: <20261221-igvm_leaks-v1-0-8602fee567ad@redhat.com>
To: qemu-devel@nongnu.org
Cc: qemu-stable@nongnu.org, Gerd Hoffmann <kraxel@redhat.com>, 
 Stefano Garzarella <sgarzare@redhat.com>, Ani Sinha <anisinha@redhat.com>, 
 Luigi Leonardi <leonardi@redhat.com>
X-Mailer: b4 0.14.3
Received-SPF: pass client-ip=170.10.133.124; envelope-from=leonardi@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -36
X-Spam_score: -3.7
X-Spam_bar: ---
X-Spam_report: (-3.7 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.9,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

qigvm_page_attrs_equal() calls igvm_get_header_data() which allocates a
buffer. According to the libigvm documentation, the buffer is valid until
it is freed by the caller or by igvm_free() when the VM is destroyed. Since
this buffer is not used anymore after the comparison, we can free it early.

Add a igvm_free_buffer() call when the buffers are available.

Fixes: c1d466d267cf ("backends/igvm: Add IGVM loader and configuration")
Signed-off-by: Luigi Leonardi <leonardi@redhat.com>
---
 backends/igvm.c | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/backends/igvm.c b/backends/igvm.c
index 4dd89282e5..8796881e9a 100644
--- a/backends/igvm.c
+++ b/backends/igvm.c
@@ -347,6 +347,7 @@ static bool qigvm_page_attrs_equal(IgvmHandle igvm, unsigned header_index,
                                    const IGVM_VHS_PAGE_DATA *page_2)
 {
     IgvmHandle data_handle1, data_handle2;
+    bool data_mismatch;
 
     /*
      * If one page has data and the other doesn't then this results in different
@@ -356,9 +357,16 @@ static bool qigvm_page_attrs_equal(IgvmHandle igvm, unsigned header_index,
                                         header_index - 1);
     data_handle2 =
         igvm_get_header_data(igvm, IGVM_HEADER_SECTION_DIRECTIVE, header_index);
-    if ((data_handle1 == IGVMAPI_NO_DATA ||
-         data_handle2 == IGVMAPI_NO_DATA) &&
-         data_handle1 != data_handle2) {
+    data_mismatch = (data_handle1 == IGVMAPI_NO_DATA ||
+                     data_handle2 == IGVMAPI_NO_DATA) &&
+                    data_handle1 != data_handle2;
+    if (data_handle1 >= 0) {
+        igvm_free_buffer(igvm, data_handle1);
+    }
+    if (data_handle2 >= 0) {
+        igvm_free_buffer(igvm, data_handle2);
+    }
+    if (data_mismatch) {
         return false;
     }
     return ((*(const uint32_t *)&page_1->flags ==

-- 
2.56.1


