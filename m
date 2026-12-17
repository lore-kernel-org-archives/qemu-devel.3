Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E97A606A31D
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 14:49:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=NkGaBK94
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeCmN-0005Js-6Z; Thu, 17 Dec 2026 09:48:24 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pbonzini@redhat.com>)
 id 1xeClq-00059S-RS
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 09:47:56 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pbonzini@redhat.com>)
 id 1xeCln-0005Jr-Bx
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 09:47:49 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797518864;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=81UTV+diHFhpZ2pOgt4gQs59Lj3ikRBLPO6lYMalOsg=;
 b=NkGaBK948mbdHPJsdjfBITgmDoH6lb51q77CDj8Wnavu6Zp1kFVlYjeU85UvHCwc/s9qqb
 FTjtTKOZ9h+CVEUdIsI0PspF6exrbPFY5wyD5egOZY9z8iYEW/LjurdSsPewgxRe+YIF6L
 mbNEbnmbF1ClaiMDUN38oEcPq70ohks=
Received: from mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-330-28uF_lQgOIqtw41T2tXKgA-1; Thu,
 17 Dec 2026 14:47:41 +0000
X-MC-Unique: 28uF_lQgOIqtw41T2tXKgA-1
X-Mimecast-MFC-AGG-ID: 28uF_lQgOIqtw41T2tXKgA_1797518859
Received: from mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.111])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id B09C9195609D; Thu, 17 Dec 2026 14:47:39 +0000 (UTC)
Received: from pbonzini-thinkpadx1carbon6th.rmtit.csb
 (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
 by mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id B9BF01800BFB; Thu, 17 Dec 2026 14:47:35 +0000 (UTC)
From: Paolo Bonzini <pbonzini@redhat.com>
To: Elizabeth Ashurov <eashurov@redhat.com>
Cc: qemu-devel@nongnu.org, kkostiuk@redhat.com, yvugenfi@redhat.com,
 marcandre.lureau@redhat.com, berrange@redhat.com, jsnow@redhat.com,
 peter.maydell@linaro.org, mchehab+huawei@kernel.org,
 pierrick.bouvier@oss.qualcomm.com, crosa@redhat.com
Subject: Re: [PATCH 1/4] scripts: Convert make-config-poison to Python
Date: Thu, 17 Dec 2026 15:47:33 +0100
Message-ID: <20261217144733.152131-1-pbonzini@redhat.com>
In-Reply-To: <20261217132313.3978365-2-eashurov@redhat.com>
References: <20261217132313.3978365-1-eashurov@redhat.com>
 <20261217132313.3978365-2-eashurov@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.111
Received-SPF: pass client-ip=170.10.133.124; envelope-from=pbonzini@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -3
X-Spam_score: -0.4
X-Spam_bar: /
X-Spam_report: (-0.4 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.98,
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
Sender: qemu-devel-bounces+qemu-devel=archiver.kernel.org@nongnu.org
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 17 Dec 2026 15:23:10 +0200, Elizabeth Ashurov wrote:
> -                      command: [find_program('scripts/make-config-poison.sh'),
> +                      command: [python, files('scripts/make-config-poison.py'),
>                                  target_configs_h])

You can drop the find_program and only leave the files() invocation.  Meson knows
to add the interpreter from the "#!" line.

> +# These switches are handled separately.
> +EXCLUDED = (
> +    b'CONFIG_TCG',
> +    b'CONFIG_USER_ONLY',
> +    b'CONFIG_SOFTMMU',
> +    b'TARGET_NOT_USING_LEGACY_LDST_PHYS_API',
> +    b'TARGET_NOT_USING_LEGACY_NATIVE_ENDIAN_API',
> +)

No need to make these byte-strings.  Please make the three scripts operate on
strings, opening the input as 'r' instead of 'rb', so that you can just
use print() instead of sys.stdout.buffer.write().

Thanks,

Paolo

> +def main():
> +    define = b'#define '
> +    identifiers = set()
> +    for filename in sys.argv[1:]:
> +        with open(filename, 'rb') as header:
> +            for line in header:
> +                if not line.startswith(define):
> +                    continue
> +                if any(excluded in line for excluded in EXCLUDED):
> +                    continue
> +                definition = line[len(define):].rstrip(b'\r\n')
> +                identifiers.add(definition.split(b' ', 1)[0])
> +
> +    for identifier in sorted(identifiers):
> +        sys.stdout.buffer.write(b'#pragma GCC poison ' + identifier + b'\n')
> +
> +
> +if __name__ == '__main__':
> +    main()
> diff --git a/scripts/make-config-poison.sh b/scripts/make-config-poison.sh
> deleted file mode 100755
> index b4d61e8bc9..0000000000
> --- a/scripts/make-config-poison.sh
> +++ /dev/null
> @@ -1,19 +0,0 @@
> -#! /bin/sh
> -
> -if test $# = 0; then
> -  exit 0
> -fi
> -
> -# Create list of config switches that should be poisoned in common code,
> -# but filter out several which are handled manually.
> -exec sed -n \
> -  -e' /CONFIG_TCG/d' \
> -  -e '/CONFIG_USER_ONLY/d' \
> -  -e '/CONFIG_SOFTMMU/d' \
> -  -e '/TARGET_NOT_USING_LEGACY_LDST_PHYS_API/d' \
> -  -e '/TARGET_NOT_USING_LEGACY_NATIVE_ENDIAN_API/d' \
> -  -e '/^#define / {' \
> -  -e    's///' \
> -  -e    's/ .*//' \
> -  -e    's/^/#pragma GCC poison /p' \
> -  -e '}' "$@" | sort -u
> -- 
> 2.55.0


