Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B82B606A32E
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 11:18:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Cq3N7fyF
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeVxi-0002pP-Iv; Fri, 18 Dec 2026 06:17:22 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <berrange@redhat.com>)
 id 1xeVxb-0002oA-Rl
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 06:17:17 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <berrange@redhat.com>)
 id 1xeVxZ-000096-Im
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 06:17:15 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797592632;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=mjNWYVMnWeVinQ9UruDHlG1KwE+6tv7+Bl+DPCOhgDg=;
 b=Cq3N7fyFBA4fNU0Fdh1pur3z0V5sHpOV4uNaK8BhWy5XkI7jHEwvcRHR1RQVLsagj6Imjy
 ux/ptivx1PHr0b4e5AnxvraDacil1fRWjnwUrpn9cBnpBlZGzUNKV607EjGsHqGvS4wWLV
 lmev61zvYbpk/ywKIiHHWY7juIGlDI0=
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-657-hK8b8JjVNCu5WS5QE-kKHw-1; Fri,
 18 Dec 2026 11:17:09 +0000
X-MC-Unique: hK8b8JjVNCu5WS5QE-kKHw-1
X-Mimecast-MFC-AGG-ID: hK8b8JjVNCu5WS5QE-kKHw_1797592629
Received: from mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.93])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 05D8319560A6
 for <qemu-devel@nongnu.org>; Fri, 18 Dec 2026 11:17:09 +0000 (UTC)
Received: from berrange.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 3F22C180047A; Fri, 18 Dec 2026 11:17:08 +0000 (UTC)
From: =?UTF-8?q?Daniel=20P=2E=20Berrang=C3=A9?= <berrange@redhat.com>
To: qemu-devel@nongnu.org
Cc: =?UTF-8?q?Daniel=20P=2E=20Berrang=C3=A9?= <berrange@redhat.com>
Subject: [PATCH 02/27] docs/system/security: remove list of accels/machines
Date: Fri, 18 Dec 2026 11:16:39 +0000
Message-ID: <20261218111704.1516266-3-berrange@redhat.com>
In-Reply-To: <20261218111704.1516266-1-berrange@redhat.com>
References: <20261218111704.1516266-1-berrange@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.93
Received-SPF: pass client-ip=170.10.129.124; envelope-from=berrange@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -3
X-Spam_score: -0.4
X-Spam_bar: /
X-Spam_report: (-0.4 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.98,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
 RCVD_IN_SBL_CSS=3.335, SPF_HELO_PASS=-0.001,
 SPF_PASS=-0.001 autolearn=no autolearn_force=no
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

The KVM and HVF accelerators are used as illustrations of
virtualization accelerators which are secure. In reality
only a subset of our virtualization accelerators are in
scope - Xen, KVM and Nitro - the others WHPX, MSHV and
HVF are all considered insecure.

A list of machines is given per architecture, while there
are no incorrectly included machines, it does omit some
that are in scope.

To avoid the task of keeping docs in sync with code, refer
users to the 'secure' tag, which can be queried via the
'help' output for -device/-accel/-machine and thus is always
accurate.

Signed-off-by: Daniel P. Berrangé <berrange@redhat.com>
---
 docs/system/security.rst | 35 ++++++++++-------------------------
 1 file changed, 10 insertions(+), 25 deletions(-)

diff --git a/docs/system/security.rst b/docs/system/security.rst
index 322ef003536..1e855d910b7 100644
--- a/docs/system/security.rst
+++ b/docs/system/security.rst
@@ -35,31 +35,16 @@ malicious:
 Bugs affecting these entities are evaluated on whether they can cause damage in
 real-world use cases and treated as security bugs if this is the case.
 
-To be covered by this security support policy you must:
-
-- use a virtualization accelerator like KVM or HVF
-- use one of the machine types listed below
-
-It may be possible to use other machine types with a virtualization
-accelerator to provide improved performance with a trusted guest
-workload, but any machine type not listed here should not be
-considered to be providing guest isolation or security guarantees,
-and falls under the "non-virtualization use case".
-
-Supported machine types for the virtualization use case, by target architecture:
-
-aarch64
-  ``virt``
-i386, x86_64
-  ``microvm``, ``xenfv``, ``xenpv``, ``xenpvh``, ``pc``, ``q35``
-s390x
-  ``s390-ccw-virtio``
-loongarch64:
-  ``virt``
-ppc64:
-  ``pseries``
-riscv32, riscv64:
-  ``virt``
+To be covered by this security support policy:
+
+- use a virtualization accelerator marked with the 'secure' tag.
+- use a machine type marked with the 'secure' tag.
+- use only devices marked with the 'secure' tag.
+- the bug reproducer must succeed with '-compat insecure-input=reject'
+  present on the command line
+
+See `security status reporting`_ below for how to query and enforce the
+'secure' tag status.
 
 Non-virtualization Use Case
 '''''''''''''''''''''''''''
-- 
2.56.1


