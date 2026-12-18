Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30BFA606A32E
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 11:19:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=MnQX4uaH
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeVyW-0003VO-1v; Fri, 18 Dec 2026 06:18:12 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <berrange@redhat.com>)
 id 1xeVxx-0002vp-E7
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 06:17:37 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <berrange@redhat.com>)
 id 1xeVxv-00032N-Vy
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 06:17:37 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797592655;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=rJ0tv1hNORBW27C1xfDykI7jhITHip/TatJ6LZ7NqZo=;
 b=MnQX4uaHYTNALBW7Kw646DvFO/q/RwtOYMLEy8RtCjRksGWwm4m+2vSBDTVG7NbCqpbkno
 WsgEaHkfc/x6QWHMItslHNgUC6fy9Zar0cqF0SihIADr1XG6xsvlFISzKTSRhM5cedsBT9
 9Gj/jFPF6URcOlPhzXWVQe+z/J8g710=
Received: from mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-605-Y1sITv4UMbqUdGDbTIkZHw-1; Fri,
 18 Dec 2026 11:17:32 +0000
X-MC-Unique: Y1sITv4UMbqUdGDbTIkZHw-1
X-Mimecast-MFC-AGG-ID: Y1sITv4UMbqUdGDbTIkZHw_1797592652
Received: from mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.93])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 0E0E3180047A
 for <qemu-devel@nongnu.org>; Fri, 18 Dec 2026 11:17:32 +0000 (UTC)
Received: from berrange.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 42577180034D; Fri, 18 Dec 2026 11:17:31 +0000 (UTC)
From: =?UTF-8?q?Daniel=20P=2E=20Berrang=C3=A9?= <berrange@redhat.com>
To: qemu-devel@nongnu.org
Cc: =?UTF-8?q?Daniel=20P=2E=20Berrang=C3=A9?= <berrange@redhat.com>
Subject: [PATCH 22/27] hw/core: check security status in bus_realize()
Date: Fri, 18 Dec 2026 11:16:59 +0000
Message-ID: <20261218111704.1516266-23-berrange@redhat.com>
In-Reply-To: <20261218111704.1516266-1-berrange@redhat.com>
References: <20261218111704.1516266-1-berrange@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.93
Received-SPF: pass client-ip=170.10.129.124; envelope-from=berrange@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -37
X-Spam_score: -3.8
X-Spam_bar: ---
X-Spam_report: (-3.8 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.98,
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Currently security status is only checked for user creatable devices
in qdev_device_add_from_qdict(). Machine types have many buses that
are built-in. Thus for a machine to be declare secure, its built-in
buses must implicitly be secure too.

We can't discover all built-in buses in an algorithmic manner, but
any used buses will eventually be realized, so by checking during
bus_set_realized() we can validate built-in buses indirectly.

Signed-off-by: Daniel P. Berrangé <berrange@redhat.com>
---
 hw/core/bus.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/hw/core/bus.c b/hw/core/bus.c
index 5d8998cc248..64c7fbb5f1c 100644
--- a/hw/core/bus.c
+++ b/hw/core/bus.c
@@ -192,6 +192,10 @@ static void bus_set_realized(Object *obj, bool value, Error **errp)
     BusClass *bc = BUS_GET_CLASS(bus);
     BusChild *kid;
 
+    if (!object_class_check_security(object_get_class(obj), errp)) {
+        return;
+    }
+
     if (value && !bus->realized) {
         if (bc->realize) {
             bc->realize(bus, errp);
-- 
2.56.1


