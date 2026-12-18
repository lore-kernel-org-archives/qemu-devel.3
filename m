Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D49D0606A31D
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 05:49:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=rLusAvbn
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeQpm-00041Y-SK; Fri, 18 Dec 2026 00:48:52 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xeQpf-0003tF-GP
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 00:48:45 -0500
Received: from mail-pl1-x633.google.com ([2607:f8b0:4864:20::633])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xeQpd-0004lC-3n
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 00:48:42 -0500
Received: by mail-pl1-x633.google.com with SMTP id
 d9443c01a7336-2f05b465cd1so8843285ad.3
 for <qemu-devel@nongnu.org>; Thu, 17 Dec 2026 21:48:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797572919; x=1798177719; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:to:subject:user-agent:mime-version:date:message-id
 :from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=TFLoVhXboumpXBCSogmXtHT9UmGQaCyyiJEEL2Z2NOw=;
 b=rLusAvbnk2U1Y2262k79LkvQfo9MpCrF6HIBgfnsGji2zs35+iXxn4loazJ9xzdmc7
 BGooH+S5vf3UPJysA6BFDLrcMV/vu4EnHGisxV4sZhU/9Y7vgssWPrZugNhTzi+fNFdv
 +MTP0R2GB6wv31aYvnyO83jktngdGFdFL2iGIbyENp4fU4V1GG9ta1AtoKaG+QUKSn/Q
 qxwjVlQRM9gZua5E7Qouh9RcGSIXxruDWE0aP7BfIxa8siySKspMerQxvRWT0eWgY0KM
 RITPfA/FE51yV9kBnIDteKgcOlqT6k54tF/HlSBpu27FrN9LzoXXK9d0knchZUBJbK+j
 HwOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797572919; x=1798177719;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:to:subject:user-agent:mime-version:date:message-id
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=TFLoVhXboumpXBCSogmXtHT9UmGQaCyyiJEEL2Z2NOw=;
 b=BVRubu7L+oqLfj2jMJXOWLNZcdswrn/58C8jEmncMwrfzDwA9F74O1BthkuwjSFm/c
 oTznZ6K07UYxHN1iZTXycv3S2lxgN7Dx+VU6sZurFtvcgg+Lz8GJW1+pqxnCplerAijN
 1Na6JkkJXGRBMKRQvTunLQ7p831aht5cZiaBJzM7ZWy4ooYCci92wV4AkUlV8UinhvGR
 hxCKo+smY9YUwnlbtcsSm5ter0C2exw8CM7KgxJWKhGdpcLlVupCOIkqUrxXiAdbE+zn
 Se35DWaLiMAcSGXtc8MtmWRmJeUTkQW9LSA7a/nuPrhgnjL8X2etibjD9J1ID/ebSNMp
 tlfQ==
X-Forwarded-Encrypted: i=1;
 AL+hErE26FTwv6i530JiN7vZVxumF9G8V9rdxk4c7FzDRVh8GGRAzHstbJgTsG0naBFqEpLh3t3AGfanctl5@nongnu.org
X-Gm-Message-State: AB4q+uEA33GLPLPkGtMnfTYDN4Vu7gY6LNsCnHxDAJ/54y9F4halc3h4
 AqAkNcM87rN6fxgUEwhvVooUJVbvrop563+1sjCfNKUbNYlB9YqfW2v2qstIcidbvDw=
X-Gm-Gg: AZFdTZcNeUByqwHVIz7wMOO3E8cKzqXIV/tlN/4D6U18YWNdX/gxZpRlIUD7IFF2tRT
 axvm8rUOFWEd25rZlirjUpKng5MYo3VIaL8z6zVI0ZMcIxCE6hHXKkGzIb1m40kH9l6yB076IPZ
 inLP8UTyb98g0rymMJS1EjoMKwoLMCIwKwVz+Gv9UYkDz+m0DDcZA67IlBiU/obXzlH1X9IQZkg
 qe/LBJB8nljhTevsMpUelHMBoHPPtwi6bLZZnb1W76OTDCV0YYDDaBr8DhdbDGn7YVIYHenXo/G
 Fa+csqR3eX/g6UrUC9NVwTFCxMnNCC2M49fBJK7K1eeZ+Cnsx9Il6jkQyGp12nSrjVsgGoU6fBO
 PNA1iR2toAnhfD6WHfLz9zKc0C2iM4a2wHqSDN2AL9xwkDv/cYjcjoYBfuge1VwEpc49MFKpyfG
 ZOEVomP/qkL0gY8VrJTQ1vIaeWS+68lh0BMOcT/zOpFpkuBgybRyvUci5jjeQbf8Il7sKriZbB3
 v+LlzZEZ8wfw0Tow7K31RadWPNr+hSVrumD4LETR9/W5B8MW0U2uCJfM3EQ6rmjMpYjFGPmoZ83
 XQJ/7JnSXqOZbD1WBzgR7jdSsZEKPuuArJ2ceXZaao3mlER7pmlucnUhN0JVG5/JnJdABJsrVQT
 CGcHuFcM9gM/4OdjkwXk=
X-Received: by 2002:a17:903:2acd:b0:2f0:3618:f170 with SMTP id
 d9443c01a7336-2f548ede731mr38052745ad.66.1797572919374; 
 Thu, 17 Dec 2026 21:48:39 -0800 (PST)
Received: from [172.16.7.11] (wyn3556827.lnk.telstra.net. [144.130.175.110])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f56332eeedsm13985585ad.22.2026.12.17.21.48.37
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 17 Dec 2026 21:48:38 -0800 (PST)
Message-ID: <90f0f2bb-d80d-4099-9f30-10b717adb936@linaro.org>
Date: Fri, 18 Dec 2026 16:48:34 +1100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PULL 00/14] Misc next patches
To: =?UTF-8?Q?Daniel_P=2E_Berrang=C3=A9?= <berrange@redhat.com>,
 qemu-devel@nongnu.org
References: <20261217160339.2839010-1-berrange@redhat.com>
From: Richard Henderson <richard.henderson@linaro.org>
Content-Language: en-US
In-Reply-To: <20261217160339.2839010-1-berrange@redhat.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::633;
 envelope-from=richard.henderson@linaro.org; helo=mail-pl1-x633.google.com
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PULL_REQUEST,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/18/26 03:03, Daniel P. Berrangé wrote:
> The following changes since commit 7d4a0db378a08964c9926612835471bc32e33b29:
> 
>    Merge tag 'pull-hex-20261216' ofhttps://github.com/qualcomm/qemu into staging (2026-12-17 13:17:06 +1100)
> 
> are available in the Git repository at:
> 
>    https://gitlab.com/berrange/qemu tags/misc-next-pull-request
> 
> for you to fetch changes up to cc53210eef56f728f95c1a56d58caa9f7ea184a8:
> 
>    monitor: remove obsolete/redundant exports (2026-12-17 16:01:55 +0000)
> 
> ----------------------------------------------------------------
> * Diagnose Anubis in front of asset download URLs
> * Robustness fixes to functional test asset handling
> * Avoid redundant pre-cache operations on tests
> * Add ability to opt-in to asset download progress
> * Fix default initializers in SM3 crypto cipher
> * Drop redundant test conditions for SM3
> * Convert from dup() to qemu_dup()
> * Cleanup monitor methods
Applied, thanks.

r~

