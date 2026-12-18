Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2124C606A32E
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 11:19:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=T3dSeca9
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeVyX-0003XG-57; Fri, 18 Dec 2026 06:18:13 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <berrange@redhat.com>)
 id 1xeVy0-0002xt-4d
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 06:17:46 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <berrange@redhat.com>)
 id 1xeVxy-0003Q0-Bn
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 06:17:39 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797592657;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=f5xYEC0PpeeieWjF2N1UGK92MU6KkBWZ6/glKYDGOtY=;
 b=T3dSeca9QLdXwxiSDbadQSOsx/pdFqixF+Y4Hu3OBQp4MfTfJ6i1O7HqroAKEgbj7+skPH
 B/IBFbQh023vrtDHB6+L7Yip4RvXMP67D92pLenkGXulMAKo+QxmZ1v++JsRCQHFLcSrer
 jgGXvtMevwmnVoM6vtZpHfImoUrx9Lw=
Received: from mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-630-IAH1ju12NHWi8BicasXpBA-1; Fri,
 18 Dec 2026 11:17:35 +0000
X-MC-Unique: IAH1ju12NHWi8BicasXpBA-1
X-Mimecast-MFC-AGG-ID: IAH1ju12NHWi8BicasXpBA_1797592654
Received: from mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.93])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 521E518004D2
 for <qemu-devel@nongnu.org>; Fri, 18 Dec 2026 11:17:34 +0000 (UTC)
Received: from berrange.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 8F247180034D; Fri, 18 Dec 2026 11:17:33 +0000 (UTC)
From: =?UTF-8?q?Daniel=20P=2E=20Berrang=C3=A9?= <berrange@redhat.com>
To: qemu-devel@nongnu.org
Cc: =?UTF-8?q?Daniel=20P=2E=20Berrang=C3=A9?= <berrange@redhat.com>
Subject: [PATCH 24/27] hw: mark interfaces secure if used from secure s390x
 machines
Date: Fri, 18 Dec 2026 11:17:01 +0000
Message-ID: <20261218111704.1516266-25-berrange@redhat.com>
In-Reply-To: <20261218111704.1516266-1-berrange@redhat.com>
References: <20261218111704.1516266-1-berrange@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.93
Received-SPF: pass client-ip=170.10.133.124; envelope-from=berrange@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -37
X-Spam_score: -3.8
X-Spam_bar: ---
X-Spam_report: (-3.8 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.98,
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

If a device is declared as secure and it implements an interface
that interface type should be considered secure too.

Signed-off-by: Daniel P. Berrangé <berrange@redhat.com>
---
 hw/s390x/s390-skeys.c | 1 +
 hw/s390x/tod-kvm.c    | 1 +
 hw/s390x/tod.c        | 1 +
 3 files changed, 3 insertions(+)

diff --git a/hw/s390x/s390-skeys.c b/hw/s390x/s390-skeys.c
index 6044f41f18a..1de3c9679cf 100644
--- a/hw/s390x/s390-skeys.c
+++ b/hw/s390x/s390-skeys.c
@@ -483,6 +483,7 @@ static const TypeInfo s390_skeys_types[] = {
         .name           = TYPE_DUMP_SKEYS_INTERFACE,
         .parent         = TYPE_INTERFACE,
         .class_size     = sizeof(DumpSKeysInterface),
+        .secure         = true,
     },
     {
         .name           = TYPE_S390_SKEYS,
diff --git a/hw/s390x/tod-kvm.c b/hw/s390x/tod-kvm.c
index c9b8896b638..93d3188e4ed 100644
--- a/hw/s390x/tod-kvm.c
+++ b/hw/s390x/tod-kvm.c
@@ -163,6 +163,7 @@ static const TypeInfo kvm_s390_tod_info = {
     .instance_init = kvm_s390_tod_init,
     .class_init = kvm_s390_tod_class_init,
     .class_size = sizeof(S390TODClass),
+    .secure = true,
 };
 
 static void register_types(void)
diff --git a/hw/s390x/tod.c b/hw/s390x/tod.c
index 81bce90c030..f72373fc303 100644
--- a/hw/s390x/tod.c
+++ b/hw/s390x/tod.c
@@ -135,6 +135,7 @@ static const TypeInfo s390_tod_info = {
     .class_init = s390_tod_class_init,
     .class_size = sizeof(S390TODClass),
     .abstract = true,
+    .secure = true,
 };
 
 static void register_types(void)
-- 
2.56.1


