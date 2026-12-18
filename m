Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E60E1606A693
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 15:25:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Hn3OCTET
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeZpo-0000sY-5x; Fri, 18 Dec 2026 10:25:28 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <berrange@redhat.com>)
 id 1xeZpb-0000qT-4G
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 10:25:16 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <berrange@redhat.com>)
 id 1xeZpX-0004MW-Pf
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 10:25:13 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797607508;
 h=from:from:reply-to:reply-to:subject:subject:date:date:
 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
 content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=kaKlDYxbITnkY2bhPwqWIUNlEQOaMEwxtIycmnXx5u4=;
 b=Hn3OCTETvSFV1CrVKAuTfPJUHBk9SxYCsjN6vm6Zfjk88r2CJlO7JLMvvAnc7V1yi68NyC
 hr6dqiu2la2dnSWUGmmlKlhVr4+HLB6q+1LZzpvlfaM02FpN1TKgToMSbNBw+6B1h4PoXK
 x/5ru6v/nyeaao75VEoymYkwVKaYpIE=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-320-kc4QvKh6NYqr7ndr9iM72w-1; Fri,
 18 Dec 2026 15:25:06 +0000
X-MC-Unique: kc4QvKh6NYqr7ndr9iM72w-1
X-Mimecast-MFC-AGG-ID: kc4QvKh6NYqr7ndr9iM72w_1797607503
Received: from mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.93])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id C9B8319541A8; Fri, 18 Dec 2026 15:25:02 +0000 (UTC)
Received: from redhat.com (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 78849180047A; Fri, 18 Dec 2026 15:25:00 +0000 (UTC)
Date: Fri, 18 Dec 2026 15:24:57 +0000
From: Daniel =?utf-8?B?UC4gQmVycmFuZ8Op?= <berrange@redhat.com>
To: Aditya Singh <adityasinghv05@gmail.com>
Cc: qemu-devel@nongnu.org, arei.gonglei@huawei.com, zhenwei.pi@linux.dev,
 th.huth+qemu@posteo.eu, qemu-stable@nongnu.org
Subject: Re: [PATCH v2] crypto: reject IV in qcrypto_cipher_setiv() for modes
 without one
Message-ID: <ayVQSeXcL35xKGxE@redhat.com>
References: <20261218130807.840573-1-adityasinghv05@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261218130807.840573-1-adityasinghv05@gmail.com>
User-Agent: Mutt/2.4.3 (2026-10-09)
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.93
Received-SPF: pass client-ip=170.10.133.124; envelope-from=berrange@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -3
X-Spam_score: -0.4
X-Spam_bar: /
X-Spam_report: (-0.4 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.931,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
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
Reply-To: Daniel =?utf-8?B?UC4gQmVycmFuZ8Op?= <berrange@redhat.com>
Sender: qemu-devel-bounces+qemu-devel=archiver.kernel.org@nongnu.org
X-Spam-Status: No, score=-18.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 18, 2026 at 06:38:07PM +0530, Aditya Singh wrote:
> qcrypto_cipher_setiv() in crypto/cipher.c is the common entry point for
> setting an IV across all crypto backends (GnuTLS, nettle, gcrypt). Until
> now it passed the IV straight to the backend without checking whether
> the cipher mode actually uses one. ECB never uses an IV, and in the
> GnuTLS backend an ECB cipher has a NULL handle because GnuTLS can't do
> ECB natively, so setting an IV passes NULL to GnuTLS and crashes QEMU.
> A guest with control of its kernel or driver can trigger this by sending
> a virtio-crypto AES-ECB or 3DES-ECB request with an IV through
> cryptodev-builtin. The backends were also inconsistent: nettle already
> rejected it, gcrypt silently ignored the IV, and GnuTLS crashed.
> 
> Check the existing mode_need_iv[] table (also used by
> qcrypto_cipher_get_iv_len()) in qcrypto_cipher_setiv() before calling
> the backend, and fail with "Setting IV is not supported" (matching the
> nettle backend) when the mode doesn't take an IV. Keeping this check in
> the generic crypto layer means the rule for which modes take an IV lives
> in one place, instead of each backend or device having to handle it on
> its own.
> 
> On gcrypt builds, an IV sent with an ECB request used to be silently
> ignored and the request succeeded; it now returns an error. Other
> in-tree callers such as block crypto (LUKS, qcow) aren't affected, since
> they only call setiv when the IV length is non-zero (and it is 0 for
> ECB), so in practice only the virtio-crypto path changes.
> 
> Resolves: https://gitlab.com/qemu-project/qemu/-/issues/5156
> Suggested-by: Daniel P. Berrangé <berrange@redhat.com>
> Cc: qemu-stable@nongnu.org
> AI-used-for: code
> Signed-off-by: Aditya Singh <adityasinghv05@gmail.com>
> ---
> v2:
> - Moved the check to the generic qcrypto_cipher_setiv() in
>   crypto/cipher.c using the existing mode_need_iv[] table, as Daniel
>   suggested, instead of only fixing it in the GnuTLS backend.
> - Dropped the GnuTLS-only change and the old patch 2/2
>   (backends/cryptodev-builtin.c), since knowing which modes take an IV
>   belongs in the crypto layer and the device check is now redundant.
> - Re-tested: AES-128-ECB and 3DES-ECB with an IV return an error with no
>   crash, CBC still works, and the crypto unit tests pass (9/9).

Reviewed-by: Daniel P. Berrangé <berrange@redhat.com>

and queued, thank you.

With regards,
Daniel
-- 
|: https://berrange.com       ~~        https://hachyderm.io/@berrange :|
|: https://libvirt.org          ~~          https://entangle-photo.org :|
|: https://pixelfed.art/berrange   ~~    https://fstop138.berrange.com :|


