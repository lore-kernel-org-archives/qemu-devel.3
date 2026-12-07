Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC328606A335
	for <qemu-devel@archiver.kernel.org>; Mon,  7 Dec 2026 19:17:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=E8RYiYto;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=jqqIdcml
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xaeDJ-0001eT-Jz; Mon, 07 Dec 2026 14:17:29 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peterx@redhat.com>) id 1xaeCx-0001Vq-8V
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 14:17:11 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peterx@redhat.com>) id 1xaeCv-0006Qc-RE
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 14:17:07 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796671025;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=8K7NBEY5VORppGR8OJumpZG3DcZ3uT8e0EmBRM1XB2M=;
 b=E8RYiYtowfkNL1sHPWrYafxA4aTPHfQ/u6SXgY3t4ZsFKSE9ei+5YzvZYLqUKPGSxmYQuY
 OYNMc0wvSEDD05gS8VyYrUAHjRWW1FPrTskaLlgrZ2qcNP0tUAlhm5rLeHVkFd9CQAFugh
 HXiokdceuYwnGdW6v7VcY1aPuec34Vg=
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com
 [209.85.219.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-3-op6ugrNAMpG5QxZZw3--cg-1; Mon, 7 Dec 2026 19:17:03 +0000
X-MC-Unique: op6ugrNAMpG5QxZZw3--cg-1
X-Mimecast-MFC-AGG-ID: op6ugrNAMpG5QxZZw3--cg_1796671022
Received: by mail-qv1-f71.google.com with SMTP id
 6a1803df08f44-923b509141aso1523716d6.1
 for <qemu-devel@nongnu.org>; Mon, 07 Dec 2026 11:17:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1796671022; x=1797275822; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=8K7NBEY5VORppGR8OJumpZG3DcZ3uT8e0EmBRM1XB2M=;
 b=jqqIdcmlQdftRgGx0FjygAFxccDuzyiRhenJFrVGPaXFDZ3rHYK4Bto8zDWKvWcrX4
 uMlRKtAe/b+9I13UHAmYRP6d7DfhLQ8Q8jNMr8ItuRSqgc+QS4ir3MttVs/g1ZJeFzHk
 uZY/l+9QzizaKYp0RTXktwEYvg/JKXyi0SgEMaCYH2md8hEqx1akOZTDdDLGL+T93GE3
 SY0djGKknuLL8L0AdWbfSMy0odF6PeLoSRUpUJxNQ7Ad2wiJ9rGCL4k4m56VRg18+x85
 ttkvYsjnH58Revypw194rT+PqACRKB3R3HaN3ok35jBU4yrCzkwLQ37cllPiXy59d0HQ
 vAOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796671022; x=1797275822;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=8K7NBEY5VORppGR8OJumpZG3DcZ3uT8e0EmBRM1XB2M=;
 b=plymVyfvox8uAKEGz1tMqTGPj4vkv8tjBjbaBdIInDrBqf+REK4F/ZcEtnKShDhmsJ
 4wZamFrNL7YqOF08CyU7o6+JIh6trBpVRaHvN6Pj0buYXR8jLxBiJUwG88LZeD90+qYK
 nNfNCYhh5K03Yuna2amPTKudXIzBRhXJxSDm9/nmCnc/vnSMrRFdl1G8vs9alfLEhtkD
 9wR2GYAje3jR1dA5ewNeXc6BoBvWgAy+MkDGJGtl4KUuCbKeX91VYcmqhPNgI18Fkblf
 1iFUErqgiwb7gC8Au9Bk72eVpuNo0j1opDeSSLjOr5SZlNff4TTX1vCfZZ5tQ+cQu29j
 6QAg==
X-Gm-Message-State: AB4q+uG2OYahAB7KK/dHEIPg0rKuYG/iynmvlzvxIRWY8O8euf9oHIWr
 VByZsl1NmsL2iqXIXmrpYxccJHgNBJR1YDupou2uqwm+rDLlEsjnJj8dsjd7Ap/Y9/5niKpgdc4
 y0rCi55bi7qFnTYQKVNcbe1pOqsAwoq66SGnOGsxSype/vRK24U1xB0B72UzTKKmgl9JnE4LOca
 G5BUVH8ulvvkSnoEndgnBV7OdmgJSyn6gj0ya7wA==
X-Gm-Gg: AZFdTZdS5Y26yOu31gY2PxmsBpaxsYU+RmANfcNehqA82+IPPLbxacDFMb7RRttIRKV
 pK4qtWdNChTDZR6507cnUH6HkfbTvUKXPTYP9ZEEpnpZZ8JJUbQPP5IZYLzE1mtp9DfcUBtK4A1
 Lu3XL2uwnV/5gL3hQAO3SrFbOG0n6wuMtKTVpHm0mrsrYk6mGmokCqtMWcf16bwrAFXbLMddGGR
 HQTBAOMmJ47x+pb6cQi3aQqVhYZekqmgKZUs+XaBJ/7HMo5wQJrk5L4uBxz4FgXzetozrNPMUzM
 rY08pamKuknQqyDSDaQGw0Dq3o6EHPlsH2HK/p37zsFaC+VEhRWExtdbNknt3W1CjBt7gRxw8v2
 QSNL4ae2ZNKnekb18hb3VhliEw9LnKovey8vuoSsbJnXD
X-Received: by 2002:ad4:5c43:0:b0:921:dac4:e52f with SMTP id
 6a1803df08f44-921e247a885mr169460166d6.43.1796671022131; 
 Mon, 07 Dec 2026 11:17:02 -0800 (PST)
X-Received: by 2002:ad4:5c43:0:b0:921:dac4:e52f with SMTP id
 6a1803df08f44-921e247a885mr169459686d6.43.1796671021383; 
 Mon, 07 Dec 2026 11:17:01 -0800 (PST)
Received: from localhost ([142.188.212.246]) by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-921e05a4e1fsm95893746d6.36.2026.12.07.11.16.59
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 11:17:00 -0800 (PST)
From: Peter Xu <peterx@redhat.com>
To: qemu-devel@nongnu.org
Cc: Jiri Denemark <jdenemar@redhat.com>, Serge Hallyn <sergeh@kernel.org>,
 Fabiano Rosas <farosas@suse.de>, Juraj Marcin <jmarcin@redhat.com>,
 peterx@redhat.com,
 Vladimir Sementsov-Ogievskiy <vsementsov@yandex-team.ru>,
 =?UTF-8?q?Daniel=20P=20=2E=20Berrang=C3=A9?= <berrange@redhat.com>,
 Haresh Khandelwal <hakhande@redhat.com>
Subject: [PATCH RFC 08/21] migration: Provide a fail label for failure with
 Error
Date: Mon,  7 Dec 2026 14:16:31 -0500
Message-ID: <20261207191644.1521268-9-peterx@redhat.com>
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

Move that to a separate "fail" tag, we'll start to reuse it.  Since we'll
also want it to work for SETUP phase too, changing the ACTIVE state to
s->state instead.

Signed-off-by: Peter Xu <peterx@redhat.com>
---
 migration/migration.c | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/migration/migration.c b/migration/migration.c
index 959c309041..cf3091ec51 100644
--- a/migration/migration.c
+++ b/migration/migration.c
@@ -3839,10 +3839,7 @@ static void *migration_thread(void *opaque)
      * devices to unplug. This to preserve migration state transitions.
      */
     if (ret) {
-        migrate_error_propagate(s, local_err);
-        migrate_set_state(&s->state, MIGRATION_STATUS_ACTIVE,
-                          MIGRATION_STATUS_FAILING);
-        goto out;
+        goto fail;
     }
 
     s->setup_time = qemu_clock_get_ms(QEMU_CLOCK_HOST) - setup_start;
@@ -3885,6 +3882,11 @@ out:
     object_unref(OBJECT(s));
     rcu_unregister_thread();
     return NULL;
+
+fail:
+    migrate_error_propagate(s, local_err);
+    migration_state_fail_unless_cancelling(s);
+    goto out;
 }
 
 static void bg_migration_vm_start_bh(void *opaque)
-- 
2.56.0


