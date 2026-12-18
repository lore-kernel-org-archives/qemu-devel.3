Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0752606A32D
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 11:38:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=fKmirLgq
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeWHO-0001Ea-HN; Fri, 18 Dec 2026 06:37:42 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <berrange@redhat.com>)
 id 1xeWHJ-0001Dz-VC
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 06:37:37 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <berrange@redhat.com>)
 id 1xeWHH-0001Kz-Tv
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 06:37:37 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797593854;
 h=from:from:reply-to:reply-to:subject:subject:date:date:
 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
 content-type:content-type:in-reply-to:in-reply-to:  references:references;
 bh=FJnjChR34V4tEM4N+Yl8Q45WL+/NGxWiBQfi34gnBSk=;
 b=fKmirLgqrZ9+e0tfxpK7ogtgqRJNvAMxxvIa4ObQQsUkzo5eE/W4Kn+KABs9vJX9ojDdNg
 YORKFNbIghtsKv5tBh44FIEUzlasVCtzqctuoyU+xEf6Lbo0qZ2cZAt+CePZdRH2ndrfdq
 NaCp/lyzLQJu+mrz/7rQuHTc8tdrtTw=
Received: from mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-210-1IJnlqwtP5Oif516Yq57nA-1; Fri,
 18 Dec 2026 11:37:29 +0000
X-MC-Unique: 1IJnlqwtP5Oif516Yq57nA-1
X-Mimecast-MFC-AGG-ID: 1IJnlqwtP5Oif516Yq57nA_1797593848
Received: from mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.95])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id A9ADE1800471; Fri, 18 Dec 2026 11:37:27 +0000 (UTC)
Received: from redhat.com (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 0761E420; Fri, 18 Dec 2026 11:37:25 +0000 (UTC)
Date: Fri, 18 Dec 2026 11:37:23 +0000
From: Daniel =?utf-8?B?UC4gQmVycmFuZ8Op?= <berrange@redhat.com>
To: Aditya Singh <adityasinghv05@gmail.com>
Cc: qemu-devel@nongnu.org, qemu-stable@nongnu.org, arei.gonglei@huawei.com,
 zhenwei.pi@linux.dev, th.huth+qemu@posteo.eu
Subject: Re: [PATCH 1/2] crypto: reject setiv when GnuTLS cipher handle is NULL
Message-ID: <ayUa86PRl85uC6XH@redhat.com>
References: <cover.1797244173.git.adityasinghv05@gmail.com>
 <0ab38ed83d7ea7e020d1e14095671df202387daa.1797244173.git.adityasinghv05@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <0ab38ed83d7ea7e020d1e14095671df202387daa.1797244173.git.adityasinghv05@gmail.com>
User-Agent: Mutt/2.4.3 (2026-10-09)
X-Scanned-By: MIMEDefang 3.6 on 10.30.177.95
Received-SPF: pass client-ip=170.10.133.124; envelope-from=berrange@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -37
X-Spam_score: -3.8
X-Spam_bar: ---
X-Spam_report: (-3.8 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.98,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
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

On Mon, Dec 14, 2026 at 04:52:47PM +0530, Aditya Singh wrote:
> In the GnuTLS backend, any ECB cipher (such as AES-ECB or 3DES-ECB)
> leaves ctx->handle NULL, because GnuTLS has no native ECB support and
> QEMU emulates it instead. If a guest with control of its
> kernel/driver sends an ECB request with a block-sized IV over
> virtio-crypto, qcrypto_cipher_setiv() passes that NULL handle to
> gnutls_cipher_set_iv() and crashes QEMU on the host.
> 
> Check !ctx->handle before the IV-size check and return -1 instead.
> Checking the handle directly guards against the NULL dereference for
> any handle-less mode, and avoids a misleading IV-size error when the
> cipher does not take an IV at all.
> 
> Resolves: https://gitlab.com/qemu-project/qemu/-/issues/5156
> Cc: qemu-stable@nongnu.org
> AI-used-for: code
> Signed-off-by: Aditya Singh <adityasinghv05@gmail.com>
> ---
>  crypto/cipher-gnutls.c.inc | 6 ++++++
>  1 file changed, 6 insertions(+)
> 
> diff --git a/crypto/cipher-gnutls.c.inc b/crypto/cipher-gnutls.c.inc
> index 963b328..5c2e8e9 100644
> --- a/crypto/cipher-gnutls.c.inc
> +++ b/crypto/cipher-gnutls.c.inc
> @@ -213,6 +213,12 @@ qcrypto_gnutls_cipher_setiv(QCryptoCipher *cipher,
>  {
>      QCryptoCipherGnutls *ctx = container_of(cipher, QCryptoCipherGnutls, base);
>  
> +    /* ECB mode has no gnutls handle and takes no IV */
> +    if (!ctx->handle) {
> +        error_setg(errp, "Setting IV is not supported in ECB mode");
> +        return -1;
> +    }

This fixes the specific bug in gnutls, and although other backends
may already have checks in the crypto library, we should fix it in
general in qcrypto_cipher_setiv(), so that we don't rely on that.


>      if (niv != ctx->blocksize) {
>          error_setg(errp, "Expected IV size %zu not %zu",
>                     ctx->blocksize, niv);

With regards,
Daniel
-- 
|: https://berrange.com       ~~        https://hachyderm.io/@berrange :|
|: https://libvirt.org          ~~          https://entangle-photo.org :|
|: https://pixelfed.art/berrange   ~~    https://fstop138.berrange.com :|


