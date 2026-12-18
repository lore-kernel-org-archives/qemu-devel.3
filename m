Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B5DB606A32D
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 09:29:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OXkd4w8y
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeUGH-0001nV-CF; Fri, 18 Dec 2026 04:28:25 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bogorodskiy@gmail.com>)
 id 1xeUGE-0001g3-Sk
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 04:28:23 -0500
Received: from mail-ed1-x532.google.com ([2a00:1450:4864:20::532])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <bogorodskiy@gmail.com>)
 id 1xeUGA-0007cV-G2
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 04:28:22 -0500
Received: by mail-ed1-x532.google.com with SMTP id
 4fb4d7f45d1cf-6bb06dc1fffso1900384a12.3
 for <qemu-devel@nongnu.org>; Fri, 18 Dec 2026 01:28:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797586093; x=1798190893; darn=nongnu.org;
 h=user-agent:in-reply-to:content-transfer-encoding
 :content-disposition:content-type:mime-version:references:message-id
 :subject:cc:to:from:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=LxZAPVNPK7kOz/83sVmVk2dHGWwcfxJEzJLhINRU/Ww=;
 b=OXkd4w8yx22aHzwHlBErzKSfzLWWv0XjX76Ps//3FsRldTuwAmMH08hUOXF0VQ72Pf
 WqX0zzPQnOqAqslsuK1824N0zc3sI6A1G/lGQrd+EZ8OER3t5qzQGgj4v1iyueWhtkz7
 VcFIJBiEeIH7kqpu3Me6DYaWXVoRNEm1jbe1bd6xfAUsU6REklVsrEmxOtqBJOEzbvVB
 Ghs4N1Jefv7rhxWCntRgTLd9vjE7CI10f6bly0MYXu0EMqAqenIysWaugdtdlZ2gmtgo
 BqWviIByWpHuVkOvTqq7H8P+i99SWnvpugPZgtUzK9lZ0bIsIQmlaPjcKUcYoo1B2fkp
 4QVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797586093; x=1798190893;
 h=user-agent:in-reply-to:content-transfer-encoding
 :content-disposition:content-type:mime-version:references:message-id
 :subject:cc:to:from:date:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=LxZAPVNPK7kOz/83sVmVk2dHGWwcfxJEzJLhINRU/Ww=;
 b=sN/r3aeoCZKU0OH2UKvK0D0/3UEDFYYo6OYAiOgBpfcZPfq5NpA9PoOa/s+1Yva3uv
 YTLMcAcKCAPykGLTQmrMZZ70zwnF88g4XxwAOc6Gf3p7RL+VL5p9KLyp7uvTZyH2ZBBW
 +1lcS7RzNhCh+D9GHPX3CmYScBexsMFKsGnvgFSTsZijSCk6KNgY4R3XhYKcQve58Zy1
 J9/zTr7y7zWYsJLtl2QF35EQh/o50Qea995Phul1+EZnMOOwG+ayifTAOErVUktMG0KL
 9r911sPacUIqUuUzM+1qWVSS7h0YUUOb8Gr+smYYi/AQ82zr0WRu0RReFP4KkmX5GcNQ
 DzZQ==
X-Gm-Message-State: AB4q+uE6GL1NdWbD9zIrx8LQA4PR6mwlJfmUBcjuosUNCNfs/FoBFUax
 Ynk0UjV+xgQKYMsLA7Gg39H3kZxKDWdS55im9g1UsbD+1gvjxZA0kWbf6aTfpdM+xyk=
X-Gm-Gg: AZFdTZd+E79BJDs/+zMgWINGa1oK8mxA7HnULCnCXY/yTRytQkk4/CYP5T0q3jBwbsz
 9sLa2ERLB3oUmJ0aMMCYxyybe2vP/zaTs8uDa2yom0lNyAKrzpX1dW7gp1KgeXgystDP8vnbP3G
 qjkyrrYBDkmO0ExJFHPs/C/nsr67nva6ZTHX28PNmDp39HvMw34PkNirMckdEStPbS2yNTAR1tq
 yD3UU7aUI9wgimPJdcsYzqMgK5T3Bjtz0MdQsdgelpvEHLtU3+CDmLTMz5X4V2DNvFd0nPAykKB
 Zx6j8ZzlG8I9pBRimsskgzGi9jenqyuxEIus2r6vaIQ94khtK7JyRoAVLQWf4GYtNdfH0A4hPOe
 OoCFRdc+zR4vaa9Ir2yo3wxOL0ehX6vyqHQQoSDe3c+KZLhb0NQoeP2PCxrw4QomK7kUPipbcUH
 2/d1wL8zdsPccXbSUwupCSIgEdR7aiB5eFAGErDILRrZITOYxUgKsKGI5hPv0xYlYZYpbmAPYxg
 ZgBG9fv+6tAYudJok7cRadkrhoz+8YgpaPeyyV2z7LDVKKCgTtcnIuH/cZgH23pW3ky2gW+ezxM
 HTK1Hka7V9GBAhZ1G9BmCslroxgQ+RXhqn+nTgdrzgx7hc8fxoirFU0lj+hXHWBEbwx59jr1kq6
 GOpf5lSuiIb2R0egppj6b2pWYKrwy1DoN+svxc5FohzXdZLRS
X-Received: by 2002:a05:6402:11ce:b0:6bc:919d:107f with SMTP id
 4fb4d7f45d1cf-6ccaf58f93bmr673861a12.18.1797586092269; 
 Fri, 18 Dec 2026 01:28:12 -0800 (PST)
Received: from tulp
 (2001-1c02-1a15-3000-2727-f7d1-9628-aa81.cable.dynamic.v6.ziggo.nl.
 [2001:1c02:1a15:3000:2727:f7d1:9628:aa81])
 by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-6c805650e7asm3723881a12.7.2026.12.18.01.28.11
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 01:28:11 -0800 (PST)
Date: Fri, 18 Dec 2026 10:26:20 +0100
From: Roman Bogorodskiy <bogorodskiy@gmail.com>
To: qemu-devel@nongnu.org
Cc: Kevin Wolf <kwolf@redhat.com>, Hanna Reitz <hreitz@redhat.com>,
 "open list:Block layer core" <qemu-block@nongnu.org>,
 Daniel =?iso-8859-1?Q?P=2E_Berrang=E9?= <berrange@redhat.com>
Subject: Re: [PATCH v3 07/10] iotests: fix test 162
Message-ID: <ayT8PHCSe7wHmJEf@tulp>
References: <20261126190054.40844-1-bogorodskiy@gmail.com>
 <20261126190054.40844-8-bogorodskiy@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261126190054.40844-8-bogorodskiy@gmail.com>
User-Agent: Mutt/2.4.3 (2026-10-09)
Received-SPF: pass client-ip=2a00:1450:4864:20::532;
 envelope-from=bogorodskiy@gmail.com; helo=mail-ed1-x532.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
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
X-Spam-Status: No, score=-14.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

  Roman Bogorodskiy wrote:

> Test 162 expects Linux error messages. These messages could
> be different on other OSes, on FreeBSD for example.
> Add a _normalize_errors() helper to cut these
> OS specific strerror() messages.
> 
> Signed-off-by: Roman Bogorodskiy <bogorodskiy@gmail.com>
> ---
>  tests/qemu-iotests/162     | 15 ++++++++++++---
>  tests/qemu-iotests/162.out |  6 +++---
>  2 files changed, 15 insertions(+), 6 deletions(-)

CC Daniel P. Berrangé. After resolving comments I did not add a --cc
when running git-send-email, and get_maintainer.pl did not pick it
because there is no Reviewed-by trailer.

Are there any outstanding issues with this patch or the series
as a whole?

> diff --git a/tests/qemu-iotests/162 b/tests/qemu-iotests/162
> index 4f01611886..a8aa61a837 100755
> --- a/tests/qemu-iotests/162
> +++ b/tests/qemu-iotests/162
> @@ -33,6 +33,13 @@ _cleanup()
>  }
>  trap "_cleanup; exit \$status" 0 1 2 3 15
>  
> +_normalize_errors()
> +{
> +    # chop off strerror() strings as they are different across OSes
> +    sed -e "s/\(address resolution failed for -1:10809\).*/\1/" \
> +        -e "s/\(Failed to connect to 'localhost:0'\).*/\1/"
> +}
> +
>  # get standard environment, filters and checks
>  . ./common.rc
>  . ./common.filter
> @@ -45,7 +52,7 @@ echo '=== NBD ==='
>  # NBD expects all of its arguments to be strings
>  
>  # So this should not crash
> -$QEMU_IMG info 'json:{"driver": "nbd", "host": -1}'
> +$QEMU_IMG info 'json:{"driver": "nbd", "host": -1}' 2>&1 | _normalize_errors
>  
>  # And this should not treat @port as if it had not been specified
>  # (We need to set up a server here, because the error message for "Connection
> @@ -78,10 +85,12 @@ echo '=== SSH ==='
>  # expected to be an integer
>  
>  # So "0" should be converted to an integer here (instead of crashing)
> -$QEMU_IMG info 'json:{"driver": "ssh", "host": "localhost", "port": "0", "path": "/foo"}'
> +$QEMU_IMG info \
> +    'json:{"driver": "ssh", "host": "localhost", "port": "0", "path": "/foo"}' 2>&1 | \
> +        _normalize_errors
>  # The same, basically (all values for --image-opts are seen as strings in qemu)
>  $QEMU_IMG info --image-opts \
> -    driver=ssh,host=localhost,port=0,path=/foo
> +    driver=ssh,host=localhost,port=0,path=/foo 2>&1 | _normalize_errors
>  
>  # This, however, should fail because of the wrong type
>  $QEMU_IMG info 'json:{"driver": "ssh", "host": "localhost", "port": 0.42, "path": "/foo"}'
> diff --git a/tests/qemu-iotests/162.out b/tests/qemu-iotests/162.out
> index f8714cb0d2..12e31e6136 100644
> --- a/tests/qemu-iotests/162.out
> +++ b/tests/qemu-iotests/162.out
> @@ -1,13 +1,13 @@
>  QA output created by 162
>  
>  === NBD ===
> -qemu-img: Could not open 'json:{"driver": "nbd", "host": -1}': address resolution failed for -1:10809: Name or service not known
> +qemu-img: Could not open 'json:{"driver": "nbd", "host": -1}': address resolution failed for -1:10809
>  image: nbd://localhost:PORT
>  image: nbd+unix://?socket=42
>  
>  === SSH ===
> -qemu-img: Could not open 'json:{"driver": "ssh", "host": "localhost", "port": "0", "path": "/foo"}': Failed to connect to 'localhost:0': Connection refused
> -qemu-img: Could not open 'driver=ssh,host=localhost,port=0,path=/foo': Failed to connect to 'localhost:0': Connection refused
> +qemu-img: Could not open 'json:{"driver": "ssh", "host": "localhost", "port": "0", "path": "/foo"}': Failed to connect to 'localhost:0'
> +qemu-img: Could not open 'driver=ssh,host=localhost,port=0,path=/foo': Failed to connect to 'localhost:0'
>  qemu-img: Could not open 'json:{"driver": "ssh", "host": "localhost", "port": 0.42, "path": "/foo"}': Parameter 'port' expects a number
>  qemu-img: Could not open 'driver=ssh,host=localhost,port=0.42,path=/foo': Parameter 'port' expects a number
>  
> -- 
> 2.56.0
> 

