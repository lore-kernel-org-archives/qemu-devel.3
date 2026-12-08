Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3896A606A334
	for <qemu-devel@archiver.kernel.org>; Tue,  8 Dec 2026 13:24:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=NBNLoM7F
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xavAx-0004K5-RZ; Tue, 08 Dec 2026 08:24:11 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <armbru@redhat.com>) id 1xavAv-0004J5-QP
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 08:24:09 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <armbru@redhat.com>) id 1xavAt-0003cs-FG
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 08:24:09 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796736247;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=tMmWT+W5IsPnOgtzhz8zBcRndXX6kjSC3ZN6LG0E9mw=;
 b=NBNLoM7FsxkltteQouoiykpaEU76osq6DX/o+h2XhqcAs2qjGlOUqjs+4ySxoDJgbdQvjy
 VhkuoPJma7tcc5MdHM4DVm8+4e8f2KZEaufrgb8F8no8K8CvQROTIrVcZkLbGA2BUPHn8Q
 rovX7NRa6QcFaWnIC2L+v9/MWZdWVT8=
Received: from mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-270-LyD8HsCbO1iWB-J75b-V_w-1; Tue,
 8 Dec 2026 13:24:03 +0000
X-MC-Unique: LyD8HsCbO1iWB-J75b-V_w-1
X-Mimecast-MFC-AGG-ID: LyD8HsCbO1iWB-J75b-V_w_1796736242
Received: from mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.111])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 2E8A61879281; Tue,  8 Dec 2026 13:24:02 +0000 (UTC)
Received: from blackfin.pond.sub.org (unknown [10.44.22.3])
 by mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id A77A218088B7; Tue,  8 Dec 2026 13:24:01 +0000 (UTC)
Received: by blackfin.pond.sub.org (Postfix, from userid 1000)
 id 454BB21E692D; Tue, 08 Dec 2026 14:23:59 +0100 (CET)
From: Markus Armbruster <armbru@redhat.com>
To: qemu-devel@nongnu.org
Cc: michael.roth@amd.com, berrange@redhat.com, vsementsov@virtuozzo.com,
 philmd@oss.qualcomm.com, pbonzini@redhat.com
Subject: [PATCH 1/4] qapi/meson: Belatedly update for generated
 qapi-features.[ch]
Date: Tue,  8 Dec 2026 14:23:56 +0100
Message-ID: <20261208132359.2886495-2-armbru@redhat.com>
In-Reply-To: <20261208132359.2886495-1-armbru@redhat.com>
References: <20261208132359.2886495-1-armbru@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.111
Received-SPF: pass client-ip=170.10.133.124; envelope-from=armbru@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -35
X-Spam_score: -3.6
X-Spam_bar: ---
X-Spam_report: (-3.6 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.838,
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
X-Spam-Status: No, score=-16.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

"make clean" leaves behind qapi/qapi-features.[ch], because we forgot
to add them to qapi_outputs.  Fix that.

Fixes: 2ebb09f34fff ("qapi: expose all schema features to code")
Signed-off-by: Markus Armbruster <armbru@redhat.com>
---
 qapi/meson.build | 1 +
 1 file changed, 1 insertion(+)

diff --git a/qapi/meson.build b/qapi/meson.build
index 7477953492a..717e5290412 100644
--- a/qapi/meson.build
+++ b/qapi/meson.build
@@ -78,6 +78,7 @@ if have_system or have_tools
 endif
 
 qapi_nonmodule_outputs = [
+  'qapi-features.c', 'qapi-features.h',
   'qapi-introspect.c', 'qapi-introspect.h',
   'qapi-type-infos.c', 'qapi-type-infos.h',
   'qapi-types.c', 'qapi-types.h',
-- 
2.55.0


