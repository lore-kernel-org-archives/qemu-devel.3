Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5356606A31C
	for <qemu-devel@archiver.kernel.org>; Sun, 29 Nov 2026 22:41:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Pnnwsf2J
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xXnZz-0005zq-HF; Sun, 29 Nov 2026 17:41:09 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xXnZb-0005yz-1z
 for qemu-devel@nongnu.org; Sun, 29 Nov 2026 17:40:43 -0500
Received: from mail-pf1-x432.google.com ([2607:f8b0:4864:20::432])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xXnZZ-0000Ga-Cl
 for qemu-devel@nongnu.org; Sun, 29 Nov 2026 17:40:42 -0500
Received: by mail-pf1-x432.google.com with SMTP id
 d2e1a72fcca58-8b9c51097e2so3863778b3a.1
 for <qemu-devel@nongnu.org>; Sun, 29 Nov 2026 14:40:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1795992035; x=1796596835; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:to:subject:user-agent:mime-version:date:message-id
 :from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=7HnDcNoCXTQY5VZJcQC6kx1zWMFJXrZTv6LilcoyMJY=;
 b=Pnnwsf2JItaBP6ITEzj32cNJbP4Bb7Lblf6yQjpKPhl3ArSD8Dxh+J2SxE2JnuOrFj
 WGEU+wjL5zbRbbJ5vru8RXDJMIpUJZKk8MGgq14OXHiZlo7qlZzjXAjKBK2g9MMvOR2F
 wQNFqrKAzUWvY4qpg51A9S94LokzW+li+Tz9K3a63SG4vQiIxehRgsYkp2n3BpXQ1qWM
 FZWrREvIvAoBAwx3vOSgWBWbaeDaef5TKnxMN6wPwqSUmYVpnouqeZPmn579OOvpO9bN
 ieH5MQWR3KUE4NEmXG8TB6Cshn5ICyciV71tIOpQvNi0/4A5mtZsa8A3hiBL25fgSLPC
 VppA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795992035; x=1796596835;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:to:subject:user-agent:mime-version:date:message-id
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=7HnDcNoCXTQY5VZJcQC6kx1zWMFJXrZTv6LilcoyMJY=;
 b=0vxASt+SgXD2THiZomoZ2Skp5I0yI1tgDdqta4b89IV6M/gKZMRHijqfgavq+zfI+X
 20h4MVe21CVOTkWwwJZdZ+SCVthWCc+xQ2rB4mUFzGtpn2rQUDJwgje/LU+eXa8h6i+f
 Sg+HPj5TKGB9gVjJbp901uSLDGtOEBEQPhx1J5syocyYdmeGrFojCJpSkD61+biaSVd1
 kgGyoIlZMIHE2zx1D1MWWCx0rKLMxdBrzMmU1BBOVQnJCBpwT+00gigyxoT890BOSDC6
 mHR+A1ULypyUsSKoBxfLvbWPgrNlwzdvdtmkTlHkmIF3+S1SuxSxBDXbwRTnhyP7yL7u
 wN/A==
X-Forwarded-Encrypted: i=1;
 AL+hErHEHgxZNqy4/p3Ti1PBkvcaTtXBdeYvNzusJAR7eYmx4d76mT39aXwxccVmMwVJ3FElmzb+ntWhGPKP@nongnu.org
X-Gm-Message-State: APuU4Z84h1iZuivipD1iv6hYd1Y1pPVqO1ozkMPMmrjAqKC/GzuQ7xBk
 +2yWkmxMf5mnUWOxYQ3DNNN3et26ng6iyycmQvb/po8VmXIgTxsbaa5QHbkaIl9C4+Q=
X-Gm-Gg: AZFdTZeKtrImKtpL2pi2AEmEgfx2OGAmDTQoGu51CFy8DoEkbxv2lhdWJpTJbu3q0+Y
 UbV59pzIajRk3tqBwrdf+ZteOZogTxnkTiomKuGmVI/fC8SHmn047BPp2Iaec6MwqdVHnwDmjDf
 SuQzmGP+Tul2BKMuLn5jqgUYsZSPnpSm3NgpQJ/vWNS855tJYWiqqb1vRfjgC7TZMxqAaxZel3w
 j701KQ1JzXOZV8eggZjItsqvS7MJ/oS4HU+OrN5gs4KSgo8PFlGlnRZHBCXTRC4Eg1ks0owBaa9
 YNtr5yWdA5ddPiVIOqQpxsR0pSEnfd89K92zeDkaVjyfqmYtIgoXIDBErUfV1bzA9MQvtJd+9uZ
 3369vzQXRSlrBsdP3MYf1jg+hQZIkeUqY7uSLuU+4JOLiBNpPKJZbwX2XZTKs/34OHk0GZy1a3r
 /a1NoaLtfanz78yBtXb0ktSt85+NMaE4cc562gCtkaA477b7dTllJdyn/cSFVT7PWTV5CvVUZcg
 XO1kM/XE35VZ3tlEFVrsGTTahS5hJfniA1ljfZoYvqf4/k316TGyd42/p1lQrLghmAeyoTwfYmN
 eCt/YrwH13B+A/Uy/NztQV+zlwhh6mieYDC/a/eaFHv3aCw=
X-Received: by 2002:a05:6a00:3d0a:b0:89e:2cbb:f1bb with SMTP id
 d2e1a72fcca58-8c87d11e8e9mr27200784b3a.44.1795992035221; 
 Sun, 29 Nov 2026 14:40:35 -0800 (PST)
Received: from [192.168.75.23] ([50.200.230.211])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8c87285c263sm16437775b3a.11.2026.11.29.14.40.33
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Sun, 29 Nov 2026 14:40:34 -0800 (PST)
Message-ID: <59e0c78d-c41a-4bb6-ba5f-7c69666537a9@linaro.org>
Date: Sun, 29 Nov 2026 14:40:32 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PULL 0/3] Fixes for 11.2: docker + plugins + gdbstub
To: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 qemu-devel@nongnu.org, peter.maydell@linaro.org, pbonzini@redhat.com,
 stefanha@redhat.com
References: <20261127165953.51257-1-pierrick.bouvier@oss.qualcomm.com>
From: Richard Henderson <richard.henderson@linaro.org>
Content-Language: en-US
In-Reply-To: <20261127165953.51257-1-pierrick.bouvier@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::432;
 envelope-from=richard.henderson@linaro.org; helo=mail-pf1-x432.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PULL_REQUEST,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/27/26 08:59, Pierrick Bouvier wrote:
> The following changes since commit 9751c62358073580cbf330a4df22077a7c6a407c:
> 
>    Update version for v11.2.0-rc2 release (2026-11-25 21:39:27 -0800)
> 
> are available in the Git repository at:
> 
>    https://gitlab.com/p-b-o/qemu tags/pbouvier/pr/fixes_11.2-20261127
> 
> for you to fetch changes up to ff4c3cf7ca6afd7f3da1a011be304f897d2d5fab:
> 
>    gdbstub: reset supported features on Supported request (2026-11-27 16:58:43 +0000)
> 
> ----------------------------------------------------------------
> Changes:
> - [PATCH] tests/lcitool: Switch to a newer version of netmap and check (Thomas Huth<thuth@redhat.com>)
>    Link:https://lore.kernel.org/qemu-devel/20261106063103.21061-1-thuth@redhat.com
> - [PATCH] contrib/plugins/uftrace_symbols.py: ignore warning reported (Pierrick Bouvier<pierrick.bouvier@oss.qualcomm.com>)
>    Link:https://lore.kernel.org/qemu-devel/20261118021020.1253822-1- 
> pierrick.bouvier@oss.qualcomm.com
> - [PATCH v2] gdbstub: reset supported features on Supported request (Pierrick Bouvier<pierrick.bouvier@oss.qualcomm.com>)
>    Link:https://lore.kernel.org/qemu-devel/20261105075346.52926-1- 
> pierrick.bouvier@oss.qualcomm.com

Applied, thanks.

r~

