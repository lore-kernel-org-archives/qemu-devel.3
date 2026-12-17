Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B76D606A31D
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 15:00:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=izSQWjTo
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeCxy-0004ea-Gd; Thu, 17 Dec 2026 10:00:23 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pbonzini@redhat.com>)
 id 1xeCxb-0004Pe-FS
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 10:00:02 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pbonzini@redhat.com>)
 id 1xeCxZ-0002ob-IS
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 09:59:58 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797519596;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=kBouPllHGR0AFtHapKNa1LRijpF6wMp8NtpmZ7QeXhQ=;
 b=izSQWjTod+onvJ4LyfpPyyJv0Lamx0Y3F1NqBu3b8WeWxRQrN0S34P30aHOSBu2GfSYLIC
 QltDZ0KscaHw6KO/yS4u2ZapGmt4BPsCrt2VC6Tg8d8FAwIF7vvm4aGXHwAwijmLj+e9Ds
 S0+wQalK/aQ9KiGDpCImNOmTRzmG6ek=
Received: from mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-662-GsWt7fJHNYqbmA3Zcd2ImQ-1; Thu,
 17 Dec 2026 14:59:52 +0000
X-MC-Unique: GsWt7fJHNYqbmA3Zcd2ImQ-1
X-Mimecast-MFC-AGG-ID: GsWt7fJHNYqbmA3Zcd2ImQ_1797519590
Received: from mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.111])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 3FF39195609E; Thu, 17 Dec 2026 14:59:50 +0000 (UTC)
Received: from pbonzini-thinkpadx1carbon6th.rmtit.csb
 (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
 by mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 4D0581801978; Thu, 17 Dec 2026 14:59:46 +0000 (UTC)
From: Paolo Bonzini <pbonzini@redhat.com>
To: Elizabeth Ashurov <eashurov@redhat.com>
Cc: qemu-devel@nongnu.org, kkostiuk@redhat.com, yvugenfi@redhat.com,
 marcandre.lureau@redhat.com, berrange@redhat.com, jsnow@redhat.com,
 peter.maydell@linaro.org, mchehab+huawei@kernel.org,
 pierrick.bouvier@oss.qualcomm.com, crosa@redhat.com
Subject: Re: [PATCH 3/4] scripts: Convert qemu-version to Python
Date: Thu, 17 Dec 2026 15:59:44 +0100
Message-ID: <20261217145944.155819-1-pbonzini@redhat.com>
In-Reply-To: <20261217132313.3978365-4-eashurov@redhat.com>
References: <20261217132313.3978365-1-eashurov@redhat.com>
 <20261217132313.3978365-4-eashurov@redhat.com>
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 17 Dec 2026 15:23:12 +0200, Elizabeth Ashurov wrote:
> Replace qemu-version.sh with Python to remove the shell dependency
> for native Windows builds. Preserve the package version and Git
> version lookup.
>
> Signed-off-by: Elizabeth Ashurov <eashurov@redhat.com>
> ---
>  meson.build             |  2 +-
>  scripts/qemu-version.py | 39 +++++++++++++++++++++++++++++++++++++++
>  scripts/qemu-version.sh | 25 -------------------------
>  3 files changed, 40 insertions(+), 26 deletions(-)
>  create mode 100644 scripts/qemu-version.py
>  delete mode 100755 scripts/qemu-version.sh
>
> diff --git a/meson.build b/meson.build
> index 698f864214..b90faf9223 100644
> --- a/meson.build
> +++ b/meson.build
> @@ -3560,7 +3560,7 @@ tracetool_depends = files(
>    'scripts/tracetool/__init__.py',
>  )
>  
> -qemu_version_cmd = [find_program('scripts/qemu-version.sh'),
> +qemu_version_cmd = [python, files('scripts/qemu-version.py'),
>                      meson.current_source_dir(),
>                      get_option('pkgversion'), meson.project_version()]

Same comment as the previous patches.

> +def git_describe(source_dir):
> +    if not (Path(source_dir) / '.git').exists():
> +        return b''
> +
> +    try:
> +        result = subprocess.run(
> +            ['git', 'describe', '--match', 'v*', '--dirty'],
> +            cwd=source_dir, stdout=subprocess.PIPE, check=False,

Add text=True and, again, there will be no need to handle CR or
do the os.fsencode() below.

Paolo

> +    return result.stdout.rstrip(b'\r\n')
> +
> +
> +def main():
> +    source_dir, pkgversion, version = sys.argv[1:]
> +    pkgversion = os.fsencode(pkgversion) or git_describe(source_dir)
> +    fullversion = os.fsencode(version)
> +    if pkgversion:
> +        fullversion += b' (%s)' % pkgversion


