Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2AFD606A32D
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 11:36:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=MjaqJaQ7
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeWFk-0000NI-3o; Fri, 18 Dec 2026 06:36:00 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <berrange@redhat.com>)
 id 1xeWF2-00006e-5Y
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 06:35:24 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <berrange@redhat.com>)
 id 1xeWEx-00040t-EF
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 06:35:13 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797593709;
 h=from:from:reply-to:reply-to:subject:subject:date:date:
 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
 content-type:content-type:in-reply-to:in-reply-to:  references:references;
 bh=VS8wXXx3KY8vDvv5BbSHifzoXtImaMTyYpKSkIY92aY=;
 b=MjaqJaQ7vPOb5aAB4eNwUbphz20U3F9tgZMfGidiaxFLy9fHWcZrtb8wOio/XPkRQRH3KN
 2ZS27DQf9ixKXId3NbZ4NBHM5xepBLaP0L+Ei1k5CKCftEYlFDZdy+1RP1dwVvB8/62MFS
 rpVhDKxd3GOlq9VPd7tkufBdlBeAZtY=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-589-q3_uwNdONju_wrUxuObpQQ-1; Fri,
 18 Dec 2026 11:35:05 +0000
X-MC-Unique: q3_uwNdONju_wrUxuObpQQ-1
X-Mimecast-MFC-AGG-ID: q3_uwNdONju_wrUxuObpQQ_1797593704
Received: from mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.93])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 348D51965631; Fri, 18 Dec 2026 11:35:04 +0000 (UTC)
Received: from redhat.com (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 4476A18004F8; Fri, 18 Dec 2026 11:35:02 +0000 (UTC)
Date: Fri, 18 Dec 2026 11:34:59 +0000
From: Daniel =?utf-8?B?UC4gQmVycmFuZ8Op?= <berrange@redhat.com>
To: Aditya Singh <adityasinghv05@gmail.com>
Cc: qemu-devel@nongnu.org, qemu-stable@nongnu.org, arei.gonglei@huawei.com,
 zhenwei.pi@linux.dev, th.huth+qemu@posteo.eu
Subject: Re: [PATCH 2/2] cryptodev-builtin: reject non-zero IV length for ECB
 ciphers
Message-ID: <ayUaY4J1WjNHrcLz@redhat.com>
References: <cover.1797244173.git.adityasinghv05@gmail.com>
 <215fda072c9011c5d9df38bd5bca3c35fbd52c16.1797244173.git.adityasinghv05@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <215fda072c9011c5d9df38bd5bca3c35fbd52c16.1797244173.git.adityasinghv05@gmail.com>
User-Agent: Mutt/2.4.3 (2026-10-09)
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
Reply-To: Daniel =?utf-8?B?UC4gQmVycmFuZ8Op?= <berrange@redhat.com>
Sender: qemu-devel-bounces+qemu-devel=archiver.kernel.org@nongnu.org
X-Spam-Status: No, score=-23.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 14, 2026 at 04:52:48PM +0530, Aditya Singh wrote:
> In cryptodev_builtin_sym_operation(), op_info->iv_len comes from the
> guest's virtio-crypto request and is passed to qcrypto_cipher_setiv()
> even for ECB ciphers, which do not use an IV. On GnuTLS builds, a
> guest with control of its kernel/driver can send an ECB
> request (AES or 3DES) with a block-sized iv_len and crash QEMU on the
> host.
> 
> Reject ECB requests with op_info->iv_len > 0 before calling
> qcrypto_cipher_setiv(), so the guest gets an error instead. Placing
> the check inside the existing iv_len > 0 branch leaves normal ECB
> requests without an IV unaffected, and makes behaviour consistent
> across all crypto backends.
> 
> On gcrypt builds, an IV sent with an ECB request was previously
> ignored silently and the request succeeded; it now fails with an
> error.
> 
> Resolves: https://gitlab.com/qemu-project/qemu/-/issues/5156
> Cc: qemu-stable@nongnu.org
> AI-used-for: code
> Signed-off-by: Aditya Singh <adityasinghv05@gmail.com>
> ---
>  backends/cryptodev-builtin.c | 4 ++++
>  1 file changed, 4 insertions(+)
> 
> diff --git a/backends/cryptodev-builtin.c b/backends/cryptodev-builtin.c
> index 55a3fbd..5250bbc 100644
> --- a/backends/cryptodev-builtin.c
> +++ b/backends/cryptodev-builtin.c
> @@ -457,6 +457,10 @@ static int cryptodev_builtin_sym_operation(
>      }
>  
>      if (op_info->iv_len > 0) {
> +        if (sess->cipher->mode == QCRYPTO_CIPHER_MODE_ECB) {
> +            error_setg(errp, "IV is not supported in ECB mode");
> +            return -VIRTIO_CRYPTO_ERR;
> +        }
>          ret = qcrypto_cipher_setiv(sess->cipher, op_info->iv,
>                                     op_info->iv_len, errp);
>          if (ret < 0) {

This change is pointless - it is just duplicating the check
already added to qcrypto_cipher_setiv. We should keep knowledge
of what modes want an IV in the crypto layer, not the device.

With regards,
Daniel
-- 
|: https://berrange.com       ~~        https://hachyderm.io/@berrange :|
|: https://libvirt.org          ~~          https://entangle-photo.org :|
|: https://pixelfed.art/berrange   ~~    https://fstop138.berrange.com :|


