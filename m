Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52AAF606A698
	for <qemu-devel@archiver.kernel.org>; Mon,  7 Dec 2026 14:55:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=FMs9bkk/;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=QQc6YNrR
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xaa89-0007pj-Fw; Mon, 07 Dec 2026 09:55:53 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <anisinha@redhat.com>)
 id 1xaa88-0007pW-D6
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 09:55:52 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <anisinha@redhat.com>)
 id 1xaa87-0007vG-08
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 09:55:52 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796655350;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=bmkoyqJA4/koFANzoNdPXnad/PoefFYc4Reh2aapoZ8=;
 b=FMs9bkk/GcHZ9fAXEm3l9IcsTYUsJJ6tKwDQE3k0Ii+jtBD+eMyP0vRQKaaRC4R5l990Gp
 0IWn7fY4vUa5Siq7G1Saqm77X6pADe9g845TulskCd7d/Fxr1SeQ+4W0eGHlDEaWYEE/TU
 b9tlTktXWAsO692kuOTrIoWfREs9+sc=
Received: from mail-dl1-f71.google.com (mail-dl1-f71.google.com
 [74.125.82.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-385-5gXyP1kQO1q2W7lLjtlDiA-1; Mon, 7 Dec 2026 14:55:48 +0000
X-MC-Unique: 5gXyP1kQO1q2W7lLjtlDiA-1
X-Mimecast-MFC-AGG-ID: 5gXyP1kQO1q2W7lLjtlDiA_1796655347
Received: by mail-dl1-f71.google.com with SMTP id
 a92af1059eb24-1b5d5e0a8cdso3288103c88.0
 for <qemu-devel@nongnu.org>; Mon, 07 Dec 2026 06:55:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1796655347; x=1797260147; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=bmkoyqJA4/koFANzoNdPXnad/PoefFYc4Reh2aapoZ8=;
 b=QQc6YNrRaydHlG0sRRM7cBkgpd6k3iAzPIabbhr3RVLL+q4Ts4qV7ACYEt+UvgPaas
 Ezjc6W3Q9Zy1dGsSZ4+IkCkWgnfcuFFUfLOhPLLVHd0NVIpBbwxQuSCqeG/P1g5nkVzx
 lcwTQL9QSvbffSSEuKmHI4Px4w+GsSMKUjjRDaREoGIzh2cgQMZQ3K8eZT33596Eoee8
 nTYvktZDhRd6RAtCcyY8h7i4bI7wZOX1bnPSTXxONsoryD80b2IOhDQnhY1ZmEqtF8PW
 f8QwuPG18jUsY5mut8VMTyexLUdhI+V2wW6ZWYPfOA6WPo5UXKtkGE6vsFeKNvHvq5q8
 GEEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796655347; x=1797260147;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=bmkoyqJA4/koFANzoNdPXnad/PoefFYc4Reh2aapoZ8=;
 b=bUUe4kXkC5vSoTtoRvu0dfSZD+WY8Faox/We/wg9mggivXBGj3RxKEkS1fMoM8afVg
 doAZ50QgKlmLHe1YACYP1wGf9mgbd8B/UBXi8EfTEoXgK7zoigMuIvbK5/z5BDOUCFnT
 2C1OtcazWPdNv1ErPuSnaCxsJdx1UbDobeEfLWDEwdl4BkThXMyHD1HijEsAFX74JvNs
 KP312AEUsVIco8RU0zW++tQaN5wX1H4w09DqcCrxnOzW6CqgLLPlkVA7xYrNdewgobP0
 sLm3lLZ7p3jpYTbhFIdyGZoFQ7jxLSk5k+17FmX3CuQrzX2328Jv7s3KmhF81dP/6JpZ
 j9HQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFxyPxmjM3Ju2VRUQRKoHFdTiS/tDI32I4RKQXEVQX8wawLulX7zouKXImBBHmhxWHJsfi+EON4RTBT@nongnu.org
X-Gm-Message-State: APuU4Z/fhtmzoPqByHiMeljSrrO71x3aEcdqcuhuyeCwI/cC7ShX9+RM
 0oz/fDUjPr4t6HN/qEC9AyUJUZhoDlyW1XnCkPqSY9WKV5rltF1oXveYIbebj7JYe7Ws+riS24n
 phykXIACMLWRziQQ7IQOCP5kqaaKQbcsSFH+EBHk68CJcf1RDFFGX9lpH
X-Gm-Gg: AZFdTZf3FpVEAQz4q/iNyIF8iREWxoq6551lyuchLQI4rTEU1FBdDC3iBqow9soPK9H
 I+QOZCRLZqD9Z177t2Rv1fWTYVQ40cEHEnMrBgYuDzVcINzb/udGGd3NM7HJaHF3Zldxd2Ui1tO
 i2aaDdv1ZaxErvwINKFtmHvDJv4qi1rdFkiMrwrEpFSPV/DbqCHkv/4Hpg2GJqv7oPk04HV0syD
 00XgVQX0FiihjyrHYOurqh0fcro4l2kOVCXeu4fol9VdWRhLTA7yRPPNZzKjDxitkgrAspiTuGu
 xbQZbFc3/M63A5uu17y5DzbMJCcqpPz+b6iqGI0z546Ybb91gI0BRyMS9A9ZCa9HzR8bamkG+wD
 L3iQ1TEVa1jQHKoQqWCsviazhMPpiD6HSDDxe3+rNsD2emK8g882nE472x8KDksge/cthRyA7pV
 P15QZgPKXI+A==
X-Received: by 2002:a05:701b:418e:10b0:1b5:b911:d048 with SMTP id
 a92af1059eb24-1b5d713a70fmr10891971c88.34.1796655347052; 
 Mon, 07 Dec 2026 06:55:47 -0800 (PST)
X-Received: by 2002:a05:701b:418e:10b0:1b5:b911:d048 with SMTP id
 a92af1059eb24-1b5d713a70fmr10891938c88.34.1796655346462; 
 Mon, 07 Dec 2026 06:55:46 -0800 (PST)
Received: from ani-lenovo.lan ([106.219.132.228])
 by smtp.googlemail.com with ESMTPSA id
 a92af1059eb24-1b5d642e254sm36750505c88.4.2026.12.07.06.55.44
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 06:55:46 -0800 (PST)
From: Ani Sinha <anisinha@redhat.com>
To: Paolo Bonzini <pbonzini@redhat.com>
Cc: Ani Sinha <anisinha@redhat.com>,
	qemu-devel@nongnu.org
Subject: [PATCH 2/3] runstate: export guest_state_rebuilt through a function
Date: Mon,  7 Dec 2026 20:24:26 +0530
Message-ID: <20261207145431.51847-3-anisinha@redhat.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261207145431.51847-1-anisinha@redhat.com>
References: <20261207145431.51847-1-anisinha@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=170.10.129.124; envelope-from=anisinha@redhat.com;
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

Thsi will help to facilitate checking  guest_state_rebuilt variable from other
places that needs it.

Signed-off-by: Ani Sinha <anisinha@redhat.com>
---
 include/system/runstate.h | 1 +
 system/runstate.c         | 8 +++++++-
 2 files changed, 8 insertions(+), 1 deletion(-)

diff --git a/include/system/runstate.h b/include/system/runstate.h
index 929379adae..fb3e308bbd 100644
--- a/include/system/runstate.h
+++ b/include/system/runstate.h
@@ -10,6 +10,7 @@ RunState runstate_get(void);
 bool runstate_is_running(void);
 bool runstate_needs_reset(void);
 void runstate_replay_enable(void);
+bool guest_state_was_rebuilt(void);
 
 typedef void VMChangeStateHandler(void *opaque, bool running, RunState state);
 typedef int VMChangeStateHandlerWithRet(void *opaque, bool running, RunState state);
diff --git a/system/runstate.c b/system/runstate.c
index 56bfc5b07d..35e0d00a32 100644
--- a/system/runstate.c
+++ b/system/runstate.c
@@ -71,6 +71,7 @@ static NotifierList exit_notifiers =
     NOTIFIER_LIST_INITIALIZER(exit_notifiers);
 
 static RunState current_run_state = RUN_STATE_PRELAUNCH;
+static bool guest_state_rebuilt;
 
 /* We use RUN_STATE__MAX but any invalid value will do */
 static RunState vmstop_requested = RUN_STATE__MAX;
@@ -199,6 +200,11 @@ bool runstate_check(RunState state)
     return current_run_state == state;
 }
 
+bool guest_state_was_rebuilt(void)
+{
+    return guest_state_rebuilt;
+}
+
 static void transitions_set_valid(const RunStateTransition *rst)
 {
     const RunStateTransition *p;
@@ -672,7 +678,7 @@ void qemu_system_reset(ShutdownCause reason)
     AccelClass *ac = ACCEL_GET_CLASS(current_accel());
     bool force_vmfd_change =
         current_machine ? current_machine->new_accel_vmfd_on_reset : false;
-    bool guest_state_rebuilt = false;
+    guest_state_rebuilt = false;
     int ret;
     ResetType type;
 
-- 
2.56.0


