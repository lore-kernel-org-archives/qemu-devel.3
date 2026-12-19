Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 115C0606A32F
	for <qemu-devel@archiver.kernel.org>; Sat, 19 Dec 2026 13:19:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=RfQfhPkf
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeuKf-0001Bv-47; Sat, 19 Dec 2026 08:18:41 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xeuKc-0001BL-6B
 for qemu-devel@nongnu.org; Sat, 19 Dec 2026 08:18:39 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xeuKa-0002PQ-MS
 for qemu-devel@nongnu.org; Sat, 19 Dec 2026 08:18:37 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797686315;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=TYn2rz9x0hGn8pEiMvKJSpZwpPbeL6o8/04bAUrm8Qc=;
 b=RfQfhPkf06vMzO0U36rHQWqKEi1w4jcDSf7BZQif+sR2efhAU7p0n3/1U9CgZRWWepYE5Q
 5sSlE3O21+aMe8TGbybDwUcWEiQSTNFqKwryDbyWTZ4u1fhZSOYqmjb+UkcFTZzsmI0pKZ
 dlZ0P5hQ/3wDezK5u3vRvHK2ZO4tCL4=
Received: from mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-313-iPy2ev0ZMoafJh659zOP3A-1; Sat,
 19 Dec 2026 13:18:34 +0000
X-MC-Unique: iPy2ev0ZMoafJh659zOP3A-1
X-Mimecast-MFC-AGG-ID: iPy2ev0ZMoafJh659zOP3A_1797686313
Received: from mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.12])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 753D81800471
 for <qemu-devel@nongnu.org>; Sat, 19 Dec 2026 13:18:33 +0000 (UTC)
Received: from localhost (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 9624D1956086; Sat, 19 Dec 2026 13:18:32 +0000 (UTC)
From: =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>
Date: Sat, 19 Dec 2026 17:17:50 +0400
Subject: [PATCH 15/23] ui/vdagent: don't flush pending clipboard with
 missing data
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261219-vdagent-v1-15-16c0418cff2d@redhat.com>
References: <20261219-vdagent-v1-0-16c0418cff2d@redhat.com>
In-Reply-To: <20261219-vdagent-v1-0-16c0418cff2d@redhat.com>
To: qemu-devel@nongnu.org
Cc: =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>
X-Developer-Signature: v=1; a=openpgp-sha256; l=1477;
 i=marcandre.lureau@redhat.com; h=from:subject:message-id;
 bh=+/yyDdkOrbn/3BDJRv4knWuJpLfzHmOwybTQ3iWtLQ8=;
 b=kA0DAAoB2ujhCXWWnOUByyZiAGsmg/eiJQEcSoBoMdYB+DjGVcsC48vEfWd/OxWfa+hdyRxwr
 IkCMwQAAQoAHRYhBIepvZM/h8YG0nb2Ldro4Ql1lpzlBQJrJoP3AAoJENro4Ql1lpzlfxsP/2+A
 6b+TmS7AUdn76fWIBbOtaTuF8rjQy8udtGJ+hHXqpM/VEQbwzQVU47FPAGF6FsVviiR+0UcttiV
 w7gk65h7p9mknUyZxJavdjMSZSkyV0FKpMJvaD+hN/j/aKxe1OP4MdWxLb4fPyA+w9L4NHMS/tm
 BVtZNsm4ZJGr3fAXq3t3J5QBkzaRVi5i10jaXGqa6jW1vzitHqsHueJuHf1P15N68+8ji9s0CAN
 0QNwQSIhwm0VGYExGEOyZzVEWX3nnTGPH5Y/Pgfo6lRmpAGl47FG95A0R1YuIQiCWdcHOtEf7kw
 kbQcELoPKLRFN96QenIM4pMej7Aa45ZeP0G9k675Lzkx7nmkKTO0jnJRM+3LRfgfkdKRKT4Hs7u
 s+N4N7ThOFrs+M8+bq9Jp4lBywRS/18mVKswGS1BdphKV1cLHBjgrATD1J9lyigLhhjlCn8X04z
 K+eC4eGswsXXtecVWpbIdPE0mmSsDMRNad5a6k2OTPyFTIuod1T0plSoYQ0IIxSshf4vbF9Uj7A
 zPFAsf6V2qNUKKMzT+RW2eGUwygdvHkTdfAZ/P7VCLan4JXyKEMLiqm/ex0sc1MtsXW45ClHkGA
 WM9QJRRns5t0FFRhH/EAM7PLM71V/0HkjBaYG02ZDymWhvgp61+2OPyJqiR9pSiD8JgwtbnE1tS
 +Ur+b
X-Developer-Key: i=marcandre.lureau@redhat.com; a=openpgp;
 fpr=87A9BD933F87C606D276F62DDAE8E10975969CE5
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.12
Received-SPF: pass client-ip=170.10.129.124;
 envelope-from=marcandre.lureau@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -40
X-Spam_score: -4.1
X-Spam_bar: ----
X-Spam_report: (-4.1 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.272,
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When the guest asks for a clipboard type whose data has not been fetched
yet, vdagent marks it in cbpending and requests it from the owner. On
VM resume, qemu_clipboard_change_state() re-notifies peers with the
existing info, which makes vdagent_clipboard_update_info() flush the
pending type although the request is still in flight. The guest
receives an empty clipboard and the pending state is cleared.

Only flush a pending type once its data is there. Still send the empty
reply when the owner reports that no data is available, so the guest
does not wait forever.

Fixes: c967ff606b99 ("ui/clipboard: delay clipboard update when not running")
AI-used-for: code
Signed-off-by: Marc-André Lureau <marcandre.lureau@redhat.com>
---
 ui/vdagent.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/ui/vdagent.c b/ui/vdagent.c
index 0bfb0f151e2f..aaea69d77ddd 100644
--- a/ui/vdagent.c
+++ b/ui/vdagent.c
@@ -468,6 +468,10 @@ static void vdagent_clipboard_update_info(VDAgentChardev *vd,
 
     for (type = 0; type < QEMU_CLIPBOARD_TYPE__COUNT; type++) {
         if (vd->cbpending[s] & (1 << type)) {
+            if (!info->types[type].data && info->types[type].available) {
+                /* request still in flight, don't send empty data */
+                continue;
+            }
             vd->cbpending[s] &= ~(1 << type);
             vdagent_send_clipboard_data(vd, info, type);
         }

-- 
2.56.1.663.g77904e546de3


