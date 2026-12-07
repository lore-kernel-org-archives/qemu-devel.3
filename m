Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A7BE606A32D
	for <qemu-devel@archiver.kernel.org>; Mon,  7 Dec 2026 19:21:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=gmflH759;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=QMrnjQ8n
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xaeDK-0001fT-B5; Mon, 07 Dec 2026 14:17:30 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peterx@redhat.com>) id 1xaeD4-0001X3-74
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 14:17:16 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peterx@redhat.com>) id 1xaeD1-0006S9-Ay
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 14:17:13 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796671031;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=ntyGBTOxw8GlxNUSCpdZDp4ATrWeW5QGggvO+74OA1w=;
 b=gmflH759s2uUcOW86EyzNxDiVAVViCU91Xew2gM5DCj3hvvvf6Ex9AkcLtF+9fScNpLzFB
 eEjpmfEUVPFtocW4ZqO2PujJDloij0C8quHdIDa+VoY8uAjX9OAK54R3MKVpEr094V2yxi
 shLSnHjQrYv2N0xNA2mV9xL/Xgo5NqM=
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com
 [209.85.222.198]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-479-fuzDM_IpMDmJbflWiBWsMw-1; Mon, 7 Dec 2026 19:17:08 +0000
X-MC-Unique: fuzDM_IpMDmJbflWiBWsMw-1
X-Mimecast-MFC-AGG-ID: fuzDM_IpMDmJbflWiBWsMw_1796671028
Received: by mail-qk1-f198.google.com with SMTP id
 af79cd13be357-934963b2bc0so666691485a.3
 for <qemu-devel@nongnu.org>; Mon, 07 Dec 2026 11:17:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1796671028; x=1797275828; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ntyGBTOxw8GlxNUSCpdZDp4ATrWeW5QGggvO+74OA1w=;
 b=QMrnjQ8ndttzMdgE55O9qEaeCMJVQ/kNEMbjR3XY1uZlNkvT3+V4sfxj9oSB3+EkfZ
 xc/NS8UWmaDSChsLbEY7G4xaKW71cI3LQzujlCCigFDQ61znUj51LliH4fy4OywXeg+0
 VgSt5+fsbVQ8LLtjBQQDk3wdNbaZdpxhPuYn/4+zCP2rYxUIFEVTU/C7IeZlAONYHnOu
 Mu6yUohRsFFZFpgAefv1929grYPG1PBG58uNd8fpv7xAE6e1hPcoV/5Fuay8+0MCRaB+
 0M9JYkD3mexzaswnp9SaoVEU1mYTkL5zmT5TRNV7adsTUAD7SoJvpYL9wjSzDFeAbfI9
 6BCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796671028; x=1797275828;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=ntyGBTOxw8GlxNUSCpdZDp4ATrWeW5QGggvO+74OA1w=;
 b=Um+VNi8mSN8sE4t5fQYEWVI09YwcueKRPPmjE2qka47JV9PPhV2AlvPn4UKz9neI3C
 IyYiKwzibaocNcgq4NQ6aKDvSZttClS1KmqPZ+xsZt+zc0GmENGOJqS6osYd607zc9n9
 wBQmi3WPvgF2pt3KvrllcThT/qAp0CKMMkIW9ZSHWO7tJxWKYN2oOj6O4tr4/RUN6sTU
 t164foQDCv9AhezKHXLcIIcmjO+TXdwpPoxiy5mUZhpmTiQR9yUs7zx2bOHfltN53beT
 E6sNhx2BTOdMDDagoALaUHG4AArbC1ulrqGzdGWkXABfZX8ptQnOEZB/y1zAHLzrKDWA
 uaJw==
X-Gm-Message-State: APuU4Z8y1hI4saGyo/gkI8RIhVjA/7yWMuhCPqq6c9ebJ9yrWfqGJUcr
 ioBUTAjCgvEmpuE/SwjbbouxTgGXjNVc28skiiY/SFN3hFN7wmEnOTb25X8s5UttZezI1mFcwbX
 UM7Nl5/PT+lJ2+OE+50UKW58js6upr91blYez+hQA26sNsDXAZpTS99rngWiq/y1Im0vkBQnp78
 qXAapgFTe55wst1oH5MKDSpEbI8Ek8JkXVSLJo9A==
X-Gm-Gg: AZFdTZc6srDUZxLzMSdGBlLqRTHTDdV7/jULiHZ++ioFTuTcTg5mq69esX9Gd2h3wdv
 +pugwkgs3XJFqDZ4o1jko2q8bk2TNIbS/FvXZ47A41RZzDYLTlSqMP300MAeEiLyfVJNb4NvtcQ
 oYIniKfr+YVwU+743TjvVoKfyuwRtqaz+G7w59SYYAs4eXE6wFtiqjOFilGAluCxhPi2OtFzzOP
 MdWn5zsyXpCBQ9QQv9O8OujzIPaSwUPaZaqPu0teKD7+R+yy7ddcpaSAsXmFrDHmWNenbTiYNko
 oURXDEZFrWsEUB2KJwmyIPPIdkQQM+kkDr25+y2N/An0rFmT0M6bufyU6Q9DJ7UEn2+hJ3t3Y+a
 kwatp5mApjzYg2DR/lopp4gIAQCx2Ncm3R2L9Aoro0Vk0
X-Received: by 2002:a05:620a:468d:b0:940:7e5c:7424 with SMTP id
 af79cd13be357-94a82f320bemr1809346285a.66.1796671027596; 
 Mon, 07 Dec 2026 11:17:07 -0800 (PST)
X-Received: by 2002:a05:620a:468d:b0:940:7e5c:7424 with SMTP id
 af79cd13be357-94a82f320bemr1809338285a.66.1796671026897; 
 Mon, 07 Dec 2026 11:17:06 -0800 (PST)
Received: from localhost ([142.188.212.246]) by smtp.gmail.com with ESMTPSA id
 af79cd13be357-94a7f50608asm1015370585a.36.2026.12.07.11.17.05
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 11:17:05 -0800 (PST)
From: Peter Xu <peterx@redhat.com>
To: qemu-devel@nongnu.org
Cc: Jiri Denemark <jdenemar@redhat.com>, Serge Hallyn <sergeh@kernel.org>,
 Fabiano Rosas <farosas@suse.de>, Juraj Marcin <jmarcin@redhat.com>,
 peterx@redhat.com,
 Vladimir Sementsov-Ogievskiy <vsementsov@yandex-team.ru>,
 =?UTF-8?q?Daniel=20P=20=2E=20Berrang=C3=A9?= <berrange@redhat.com>,
 Haresh Khandelwal <hakhande@redhat.com>
Subject: [PATCH RFC 11/21] migration/multifd: Add tracepoints for setup and
 state cleanup
Date: Mon,  7 Dec 2026 14:16:34 -0500
Message-ID: <20261207191644.1521268-12-peterx@redhat.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261207191644.1521268-1-peterx@redhat.com>
References: <20261207191644.1521268-1-peterx@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=170.10.129.124; envelope-from=peterx@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -30
X-Spam_score: -3.1
X-Spam_bar: ---
X-Spam_report: (-3.1 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.257,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

QEMU almost never cared about multifd state cleanup, but it will need to
now with handshake, for example, in a postcopy recovery that has multifd
enabled, we need to cleanly release all resources and re-establish
everything.  Add some trace points to track these.

Signed-off-by: Peter Xu <peterx@redhat.com>
---
 migration/multifd.c    | 6 ++++++
 migration/trace-events | 4 ++++
 2 files changed, 10 insertions(+)

diff --git a/migration/multifd.c b/migration/multifd.c
index 7789e4f3a4..d638908e8b 100644
--- a/migration/multifd.c
+++ b/migration/multifd.c
@@ -557,6 +557,7 @@ static bool multifd_send_cleanup_channel(MultiFDSendParams *p, Error **errp)
 
 static void multifd_send_cleanup_state(void)
 {
+    trace_multifd_send_cleanup_state();
     file_cleanup_outgoing_migration();
     socket_cleanup_outgoing_migration();
     multifd_device_state_send_cleanup();
@@ -928,6 +929,8 @@ bool multifd_send_setup(Error **errp)
         return true;
     }
 
+    trace_multifd_send_setup();
+
     thread_count = migrate_multifd_channels();
     multifd_send_state = g_malloc0(sizeof(*multifd_send_state));
     multifd_send_state->params = g_new0(MultiFDSendParams, thread_count);
@@ -1146,6 +1149,7 @@ static void multifd_recv_cleanup_channel(MultiFDRecvParams *p)
 
 static void multifd_recv_cleanup_state(void)
 {
+    trace_multifd_recv_cleanup_state();
     qemu_sem_destroy(&multifd_recv_state->sem_sync);
     g_free(multifd_recv_state->params);
     multifd_recv_state->params = NULL;
@@ -1474,6 +1478,8 @@ int multifd_recv_setup(Error **errp)
         return 0;
     }
 
+    trace_multifd_recv_setup();
+
     thread_count = migrate_multifd_channels();
     multifd_recv_state = g_malloc0(sizeof(*multifd_recv_state));
     multifd_recv_state->params = g_new0(MultiFDRecvParams, thread_count);
diff --git a/migration/trace-events b/migration/trace-events
index a6e11451f1..bf85f880da 100644
--- a/migration/trace-events
+++ b/migration/trace-events
@@ -136,6 +136,8 @@ multifd_new_send_channel_async(uint8_t id) "channel %u"
 multifd_new_send_channel_async_error(uint8_t id, void *err) "channel=%u err=%p"
 multifd_recv_unfill(uint8_t id, uint64_t packet_num, uint32_t flags, uint32_t next_packet_size) "channel %u packet_num %" PRIu64 " flags 0x%x next packet size %u"
 multifd_recv_new_channel(uint8_t id) "channel %u"
+multifd_recv_cleanup_state(void) ""
+multifd_recv_setup(void) ""
 multifd_recv_sync_main(long packet_num) "packet num %ld"
 multifd_recv_sync_main_signal(uint8_t id) "channel %u"
 multifd_recv_sync_main_wait(uint8_t id) "iter %u"
@@ -144,7 +146,9 @@ multifd_recv_thread_end(uint8_t id, uint64_t packets) "channel %u packets %" PRI
 multifd_recv_thread_start(uint8_t id) "%u"
 multifd_send_fill(uint8_t id, uint64_t packet_num, uint32_t flags, uint32_t next_packet_size) "channel %u packet_num %" PRIu64 " flags 0x%x next packet size %u"
 multifd_send_ram_fill(uint8_t id, uint32_t normal, uint32_t zero) "channel %u normal pages %u zero pages %u"
+multifd_send_cleanup_state(void) ""
 multifd_send_error(uint8_t id) "channel %u"
+multifd_send_setup(void) ""
 multifd_send_sync_main(long packet_num) "packet num %ld"
 multifd_send_sync_main_signal(uint8_t id) "channel %u"
 multifd_send_sync_main_wait(uint8_t id) "channel %u"
-- 
2.56.0


