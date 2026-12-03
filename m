Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B293A606A322
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 08:10:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ZgOvgB0V;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=M7O7032t
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZ1sX-0003dh-2K; Thu, 03 Dec 2026 03:09:21 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <thuth@redhat.com>) id 1xZ1sB-0003cw-Hc
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 03:09:00 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <thuth@redhat.com>) id 1xZ1s6-0003ex-Q2
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 03:08:57 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796285334;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
 bh=W7A77PtEFYVeJ3MFsZgPipLt1W1EJdoBxtw6w9IHSTM=;
 b=ZgOvgB0VjV+fUvHjtWHytU/21g+T9DQ45a6hmb9Z8JGDw7uj6D7SDgZHUV/ou4T2MjImvq
 dU3F1CS6SkSUSKL2VRNVEQ8u6wN5MisnV/ln3aT4S1TH4FIbWZOEpOEN//7emEPiO8gvP2
 mcCuO6Yd49VD/zveGt1HX+4zO7PxuOw=
Received: from mail-wr1-f69.google.com (mail-wr1-f69.google.com
 [209.85.221.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-77-1WzbwhygO1mtLEXmC9CxWQ-1; Thu, 3 Dec 2026 08:08:49 +0000
X-MC-Unique: 1WzbwhygO1mtLEXmC9CxWQ-1
X-Mimecast-MFC-AGG-ID: 1WzbwhygO1mtLEXmC9CxWQ_1796285328
Received: by mail-wr1-f69.google.com with SMTP id
 ffacd0b85a97d-4c6ed3aad4cso2205869f8f.1
 for <qemu-devel@nongnu.org>; Thu, 03 Dec 2026 00:08:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1796285328; x=1796890128; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
 :cc:content-language:references:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=W7A77PtEFYVeJ3MFsZgPipLt1W1EJdoBxtw6w9IHSTM=;
 b=M7O7032tLZV3wqq58WasRSOpkq6IQnHR/lb+lGMFoJoiU+EBzZ1Uwe0WdS81l0ui93
 vwCRGmGP/sjEeCFeIZ/iW4JACQCVhOOKgnWyqX0Wfu2sPpvzgZbIAvmVLWztjrzjDlCf
 LmIeU4etBFT3YOAro6WTBkjbVDMnqM/4uNZd/MhHQ0NU0utlzV8+kyCFVzGtiiIYee/S
 Q0heAIqwiFjZW4lHeEYd4vwYfFfLEu4N7ETXO/3vnoDvqN/FdcetPSomn4KGhHctwXbH
 FPOOWnnxKPtpJvD3D70mSABqwDEvtVOMYu+2554ReeEtiqjX0FKsYlQgC/DbNo1Q/jq7
 6eaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796285328; x=1796890128;
 h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
 :cc:content-language:references:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=W7A77PtEFYVeJ3MFsZgPipLt1W1EJdoBxtw6w9IHSTM=;
 b=1uuD8RYlFCZry5OmzqqzmnhAU9zLSDE7jz5+WfCY7Jqae666IRt0PoUV0sCtBYj8J3
 zNuU6uZL6JXW2aBiumHREjInWHSIC4r6qCu+HgT2vGMTjvpOeS5xo2Ro0yNkRVkfjB8r
 C42EEvyI0OCEAuU2rLWQfpSnXj2wV9thdmddbe25RbCj5qon4okQipwVvgOTPtJqVxGH
 lDs81vVfRjI+ezwBZN9FGR987eEkq2Dx/3+NRQQJLieNDaYg3IAUyOfHcg2L0yqU2WMi
 MWv28lhG3dT+VyiJnkIJd3IqrYr++TNZGdayKx2lDWCOWJ0tg9RG1VX0W/brcg02Wo24
 8Fcw==
X-Forwarded-Encrypted: i=1;
 AL+hErHO1JHggfK2tnbn0xcxvc2dnOxy8HDSmgjH4TLoAEe1e51uKGurauxWqBLWbSkOwkE675OeLj4zN9tx@nongnu.org
X-Gm-Message-State: APuU4Z9V1aeS62HC2ZkbZgyS8YjqLgqwRW+aNgJqwx01c9twpTH2OamZ
 higMxEBT2w/HvJg6xwQz3nPhlRUPCD0FGi/sCMQUIQyMAbchL+4rW9knX1WqFb2O19I5IHcW3cz
 M9I1VpwpREUC2UKYLU4XwlfNeosudwHsEpJzIvpun4VvtvIbvVErmoOkf
X-Gm-Gg: AZFdTZdJHp+0w6YOlOeDH25H+2NAs/BnF/81/0Tx8LPJe6MWwHzURQPtn60wXMuZxeV
 2/4HoBBINwII3ZWdK/oPwD8LQ4uQy5f07sx62Tj0by92yV4eIdbRd2YWBOHiW1oGdICnG2YgzX6
 sC5OgBWzpdeGqfVhhNLX6onDxpHdHsxKg36OE009y/hqzfdDxPc6fQjLeWb3LwQN+b1UHMThVhd
 gPo2yavYiwl9ZHrvnqGODEV4Deqx1a25cDnIQar/p3P9oMdjQcezeFCo6vx0CKHP2fsOQxoZFno
 CczC0ftldZJMAcN0OFo+E3NCs9RBMOCw0q33bNKng2oorpIt/0Z8tfgU6HY0Q+g8XeiEXXbg/5R
 frWSRHsYGbrAGAU9M5ZVIgGgQa1h9/FN+rM/NoRPxemZc
X-Received: by 2002:a05:6000:2dc5:b0:4a6:67e2:5c6d with SMTP id
 ffacd0b85a97d-4abb400bb31mr81243817f8f.13.1796285327995; 
 Thu, 03 Dec 2026 00:08:47 -0800 (PST)
X-Received: by 2002:a05:6000:2dc5:b0:4a6:67e2:5c6d with SMTP id
 ffacd0b85a97d-4abb400bb31mr81243760f8f.13.1796285327489; 
 Thu, 03 Dec 2026 00:08:47 -0800 (PST)
Received: from [192.168.0.9] ([47.64.113.95]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab6b10b5f6sm77018484f8f.34.2026.12.03.00.08.46
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 03 Dec 2026 00:08:46 -0800 (PST)
Message-ID: <6d208933-b553-4383-8170-a1adb9f2a628@redhat.com>
Date: Thu, 3 Dec 2026 09:08:45 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH RISU] risugen: Add --seed option
To: =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 qemu-devel@nongnu.org
References: <20261202215149.44309-1-philmd@oss.qualcomm.com>
Content-Language: en-US
Cc: Peter Maydell <peter.maydell@linaro.org>
From: Thomas Huth <thuth@redhat.com>
Autocrypt: addr=thuth@redhat.com; keydata=
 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
In-Reply-To: <20261202215149.44309-1-philmd@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=170.10.129.124; envelope-from=thuth@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Am 02.12.26 um 22:51 schrieb Philippe Mathieu-Daudé:
> Every architecture backend hard-codes srand(0), so all
> generated test binaries for a given pattern set are identical.
> 
> Add a '--seed N' option (default 0, so the default output
> is unchanged) and pass it down to the backends through the
> parameters hash, to get different random sequences from the
> same patterns.
> 
> Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
> ---
>   README                 | 4 ++++
>   risugen                | 4 ++++
>   risugen_arm.pm         | 2 +-
>   risugen_loongarch64.pm | 2 +-
>   risugen_m68k.pm        | 2 +-
>   risugen_ppc64.pm       | 2 +-
>   risugen_s390x.pm       | 2 +-
>   7 files changed, 13 insertions(+), 5 deletions(-)
> 
> diff --git a/README b/README
> index 35e8b29..58691e8 100644
> --- a/README
> +++ b/README
> @@ -85,6 +85,10 @@ An alternative to using regular expression patterns is to use the
>   --group specifier. This relies on the configuration file having been
>   annotated with suitable @ markers.
>   
> +The generated instructions and register values are pseudo-random but
> +deterministic: the same options always produce the same binary. Use
> +--seed N (default 0) to get a different random sequence.
> +
>   This binary can then be passed to the risu program, which is
>   written in C. You need to run risu on both an ARM native target
>   and on the program under test. The ARM native system is the 'master'
> diff --git a/risugen b/risugen
> index 2800b8b..a8a82fa 100755
> --- a/risugen
> +++ b/risugen
> @@ -293,6 +293,7 @@ and outputfile is the generated raw binary file.
>   
>   Valid options:
>       --numinsns n : generate n instructions (default is 10000)
> +    --seed n     : seed for the random number generator (default is 0)
>       --fpscr n    : set initial FPSCR (arm) or FPCR (aarch64) value (default is 0)
>       --condprob p : [ARM only] make instructions conditional with probability p
>                      (default is 0, ie all instructions are always executed)
> @@ -319,6 +320,7 @@ sub main()
>       my $numinsns = 10000;
>       my $condprob = 0;
>       my $fpscr = 0;
> +    my $seed = 0;
>       my $fp_enabled = 1;
>       my $sve_enabled = 0;
>       my $big_endian = 0;
> @@ -327,6 +329,7 @@ sub main()
>       GetOptions( "help" => sub { usage(); exit(0); },
>                   "numinsns=i" => \$numinsns,
>                   "fpscr=o" => \$fpscr,
> +                "seed=i" => \$seed,
>                   "group=s" => \@groups,
>                   "pattern=s" => \@pattern_re,
>                   "not-pattern=s" => \@not_pattern_re,
> @@ -364,6 +367,7 @@ sub main()
>       my %params = (
>           'condprob' => $condprob,
>           'fpscr' => $fpscr,
> +        'seed' => $seed,
>           'numinsns' => $numinsns,
>           'fp_enabled' => $fp_enabled,
>           'sve_enabled' => $sve_enabled,
> diff --git a/risugen_arm.pm b/risugen_arm.pm
> index 8d423b1..2fbac78 100644
> --- a/risugen_arm.pm
> +++ b/risugen_arm.pm
> @@ -1104,7 +1104,7 @@ sub write_test_code($$$$$$$$)
>       $condprob = 1 - $condprob;
>   
>       # TODO better random number generator?

Would it make sense to remove all those TODO comments now?

Apart from that, patch looks fine to me, so:
Reviewed-by: Thomas Huth <thuth@redhat.com>


> -    srand(0);
> +    srand($params->{ 'seed' });
>   
>       print "Generating code using patterns: @keys...\n";
>       progress_start(78, $numinsns);[...]


