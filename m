Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6067C606A31D
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 09:24:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=TaoEW9O/
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdOlP-0004l4-Mo; Tue, 15 Dec 2026 04:24:03 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <kraxel@redhat.com>) id 1xdOlN-0004kG-JE
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 04:24:01 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <kraxel@redhat.com>) id 1xdOlL-0006XS-VA
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 04:24:01 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797326639;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=nzYaQaVXPTlQH9U+z24N889k5ivpR/JoVsZE/EqCLaU=;
 b=TaoEW9O/TqM+bJyZzmCYmnqh1yxCwWg5CH7mrJ9BIDUTqdZv31WF98ybI/kM0pX//xvBT6
 mX8haKrVOT2TczAo2uc0vPemeLIkhjrFPLnU/lCSLTMNWtBKJPMYtW59FMdjjnY2sYC0pu
 SLrM8Lf/aUtVtv0TwirT1x7CKwA4WJU=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-449-P3ahoKiIMe-CKt9oD4UdDg-1; Tue,
 15 Dec 2026 09:23:56 +0000
X-MC-Unique: P3ahoKiIMe-CKt9oD4UdDg-1
X-Mimecast-MFC-AGG-ID: P3ahoKiIMe-CKt9oD4UdDg_1797326636
Received: from mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.111])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 169D819560B2
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 09:23:56 +0000 (UTC)
Received: from sirius.home.kraxel.org (unknown [10.44.48.48])
 by mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 9D1CE1800257; Tue, 15 Dec 2026 09:23:55 +0000 (UTC)
Received: by sirius.home.kraxel.org (Postfix, from userid 1000)
 id C988C180124B; Tue, 15 Dec 2026 10:18:28 +0100 (CET)
From: Gerd Hoffmann <kraxel@redhat.com>
To: qemu-devel@nongnu.org
Cc: Gerd Hoffmann <kraxel@redhat.com>
Subject: [PATCH 2/2] roms/edk2: add edk2-x86_64-vars.fd (binary)
Date: Tue, 15 Dec 2026 10:18:28 +0100
Message-ID: <20261215091828.216006-3-kraxel@redhat.com>
In-Reply-To: <20261215091828.216006-1-kraxel@redhat.com>
References: <20261215091828.216006-1-kraxel@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.111
Received-SPF: pass client-ip=170.10.129.124; envelope-from=kraxel@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -9
X-Spam_score: -1.0
X-Spam_bar: -
X-Spam_report: (-1.0 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.583,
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
X-Spam-Status: No, score=-22.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Removing the 32-bit edk2 builds did also remove the variable store
template which was shared between i386 and x86_64.  Restore it.
Also rename to edk2-x86_64-vars.fd to avoid confusion.

Fixes: 403337f1e661 ("edk2: drop 32-bit binaries (ia32 and arm)")
Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/4883
Signed-off-by: Gerd Hoffmann <kraxel@redhat.com>
---
 pc-bios/edk2-x86_64-vars.fd.bz2 | Bin 0 -> 190 bytes
 1 file changed, 0 insertions(+), 0 deletions(-)
 create mode 100644 pc-bios/edk2-x86_64-vars.fd.bz2

diff --git a/pc-bios/edk2-x86_64-vars.fd.bz2 b/pc-bios/edk2-x86_64-vars.fd.bz2
new file mode 100644
index 0000000000000000000000000000000000000000..4a1bc45238809adef4d50ab2136b7664c6abf70b
GIT binary patch
literal 190
zcmV;v073skT4*^jL0KkKS*oqj5&!@K_x=6E#0UVbN#(&<hCl(%MhX`Z;5dLl2mwF<
zC<~wfgdt5wsgddc0|*9#5vQopkn&F`$Rw1F000dD000000v4z>kSHaA5DexsZ<GR?
z1a-14g1O}G&nL-`+}@+vQZEv|c;bPs8=+bdzDt=3I?*C$mx_~05Skgv<R4Y~w?;@J
sAOIi`eYx|)pIHI~0oj2dKpj~m0s#Dy1OQcF0l$m6BAh5lRaWQ;0H)_h`~Uy|

literal 0
HcmV?d00001

-- 
2.56.1


