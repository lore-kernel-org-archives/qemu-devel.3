Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6CF6606A338
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 14:57:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=aLOaacD+
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeCuz-0002Ps-0I; Thu, 17 Dec 2026 09:57:17 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pbonzini@redhat.com>)
 id 1xeCuh-0002Fw-PQ
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 09:56:59 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pbonzini@redhat.com>)
 id 1xeCue-0006qj-9G
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 09:56:58 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797519415;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=Pq8NHikstfMY3q3u/P0vg9jK8wSjvhC7Dgeq7xrFf/E=;
 b=aLOaacD+xJyoimOo+43FMiOBz/TvRI9ushiNUuoJMdoe5ptHzloxDGLR/q+ooS0LUVlNB8
 rCIOC9jgsZ+IhOZvzXw28fS8sAUe5iVZsHwcCpT9sH1FT1Fay/743AUeu/KfZUeK46GSnW
 NLNaM+TJ/QXaKP8t5rBu7g3uSZilJgk=
Received: from mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-320-kz6MoKhRP6WBTURaSitheQ-1; Thu,
 17 Dec 2026 14:56:53 +0000
X-MC-Unique: kz6MoKhRP6WBTURaSitheQ-1
X-Mimecast-MFC-AGG-ID: kz6MoKhRP6WBTURaSitheQ_1797519411
Received: from mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.17])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 967CC18004F5; Thu, 17 Dec 2026 14:56:51 +0000 (UTC)
Received: from pbonzini-thinkpadx1carbon6th.rmtit.csb
 (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
 by mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 385921956086; Thu, 17 Dec 2026 14:56:46 +0000 (UTC)
From: Paolo Bonzini <pbonzini@redhat.com>
To: Elizabeth Ashurov <eashurov@redhat.com>
Cc: qemu-devel@nongnu.org, kkostiuk@redhat.com, yvugenfi@redhat.com,
 marcandre.lureau@redhat.com, berrange@redhat.com, jsnow@redhat.com,
 peter.maydell@linaro.org, mchehab+huawei@kernel.org,
 pierrick.bouvier@oss.qualcomm.com, crosa@redhat.com
Subject: Re: [PATCH 2/4] scripts: Convert hxtool to Python
Date: Thu, 17 Dec 2026 15:56:45 +0100
Message-ID: <20261217145645.154839-1-pbonzini@redhat.com>
In-Reply-To: <20261217132313.3978365-3-eashurov@redhat.com>
References: <20261217132313.3978365-1-eashurov@redhat.com>
 <20261217132313.3978365-3-eashurov@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.17
Received-SPF: pass client-ip=170.10.133.124; envelope-from=pbonzini@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -37
X-Spam_score: -3.8
X-Spam_bar: ---
X-Spam_report: (-3.8 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.98,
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 17 Dec 2026 15:23:11 +0200, Elizabeth Ashurov wrote:
> Replace the shell-based header generator with Python to support
> native Windows builds. Keep the -h option and normalize CRLF
> line endings.
>
> Name the new script hx-to-header.py to avoid a naming conflict
> with the Sphinx hxtool extension.
>
> Update the Meson build rules and developer documentation.
>
> Signed-off-by: Elizabeth Ashurov <eashurov@redhat.com>
> ---
>  docs/devel/docs.rst     |  4 +--
>  meson.build             |  4 +--
>  scripts/hx-to-header.py | 59 +++++++++++++++++++++++++++++++++++++++++
>  scripts/hxtool          | 57 ---------------------------------------
>  4 files changed, 63 insertions(+), 61 deletions(-)
>  create mode 100644 scripts/hx-to-header.py
>  delete mode 100755 scripts/hxtool
>
> diff --git a/docs/devel/docs.rst b/docs/devel/docs.rst
> index 7fe7e44429..4242241b14 100644
> --- a/docs/devel/docs.rst
> +++ b/docs/devel/docs.rst
> @@ -14,8 +14,8 @@ The documentation for QEMU command line options and Human Monitor Protocol
>  (HMP) commands is written in files with the ``.hx`` suffix. These
>  are processed in two ways:
>  
> - * ``scripts/hxtool`` creates C header files from them, which are included
> -   in QEMU to do things like handle the ``--help`` option output
> + * ``scripts/hx-to-header.py`` creates C header files from them, which are
> +   included in QEMU to do things like handle the ``--help`` option output
>   * a Sphinx extension in ``docs/sphinx/hxtool.py`` generates rST output
>     to be included in the HTML or manpage documentation
>  
> diff --git a/meson.build b/meson.build
> index fc1a9cb1bf..698f864214 100644
> --- a/meson.build
> +++ b/meson.build
> @@ -3514,7 +3514,6 @@ run = configure_file(input: 'run.in',
>                       configuration: run_config)
>  run_command('chmod', 'a+x', run, check: true)
>  
> -hxtool = find_program('scripts/hxtool')
>  shaderinclude = find_program('scripts/shaderinclude.py')
>  qapi_gen = find_program('scripts/qapi-gen.py')
>  qapi_gen_depends = [ meson.current_source_dir() / 'scripts/qapi/__init__.py',
> @@ -3588,7 +3587,8 @@ foreach d : hx_headers
>                  input: files(d[0]),
>                  output: d[1],
>                  capture: true,
> -                command: [hxtool, '-h', '@INPUT0@'])
> +                command: [python, files('scripts/hx-to-header.py'),
> +                          '-h', '@INPUT0@'])

As in patch 1, no need for "pytthon" - just use find_program('scripts/hx-to-header.py').

> +def hxtoh(source):
> +    in_rst = False
> +    seen_name = False
> +
> +    for line in source:
> +        # The shell reader skipped a final line without a newline.
> +        if not line.endswith(b'\n'):
> +            break

Ok, this was clearly done with AI.  The conversion needs to make sense, not
to be a copy of what was done by the shell script.  Drop this.

> +        line = line[:-1].removesuffix(b'\r').strip(b' \t')

If you had written it yourself, you would have used 'r', which would have
activated universal newlines, and therefore would have made the
`line[:-1].removesuffix(b'\r')` unnecessary.

You probably also wouldn't have added the strip() call, which is indeed
completely unnecessary.

An LLM on the other hand would have been very handy in preparing a
difference test between the old shell script and a new readable Python
script.

> +        with open(sys.argv[2], 'rb') as source:
> +            if sys.argv[1] != '-h':
> +                return 1
> +            hxtoh(source)
> +    except OSError as error:
> +        print(f'Error: {error}', file=sys.stderr)
> +        return 2

No need for the OSError check.  If there is one, there are bigger problems.

Paolo


