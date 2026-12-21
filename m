Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2C3E606A31A
	for <qemu-devel@archiver.kernel.org>; Mon, 21 Dec 2026 23:27:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=J0pBQgcg
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfmmW-0006op-Mz; Mon, 21 Dec 2026 18:27:04 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xfmmT-0006oI-RM
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 18:27:02 -0500
Received: from mail-dy1-x132b.google.com ([2607:f8b0:4864:20::132b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xfmmS-00005b-0T
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 18:27:01 -0500
Received: by mail-dy1-x132b.google.com with SMTP id
 5a478bee46e88-387486ad5abso500467eec.0
 for <qemu-devel@nongnu.org>; Mon, 21 Dec 2026 15:26:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797895618; x=1798500418; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:to:subject:user-agent:mime-version:date:message-id
 :from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=VdDLk1tbwhY5W8UVc+pHT2MtQ7NSgHQFZDoDqy3eUE4=;
 b=J0pBQgcgXR46KN1rhNvIJLn/abhyItQCdNnoZ+HmGvjr6rJ9ISnXGKOs+nEnDrz2GX
 psU4PCB+apJKljFDDchF+UH6l1JwvnnDcaTyZKnXtY+cF4clFHArj1PKE/xlUP+iHV7D
 JksQ6cqvDiAYeUya8oP4ucaSjaqpIUMOhBfVhVEf2aZctiidEczbwd2Vx1qmDvsrpR/B
 0XFEykQhUV5g7+s7tseJMLJBI2TCILlJgBJeEVxpAKYk1YXE4oWLX7Ll98oZq0UN3oRZ
 vIHMv+UIQS6guPIT32HeJwIL1KhpElM50ONs5jTmYKt5ru31Hb4KftXiet0oZ8rmOkJK
 +hKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797895618; x=1798500418;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:to:subject:user-agent:mime-version:date:message-id
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=VdDLk1tbwhY5W8UVc+pHT2MtQ7NSgHQFZDoDqy3eUE4=;
 b=n25vbf3YV1cNu9WWe7no+UU6eCxQUtvNL++XmCGTn9PU6Ljf+QCDfGnYGTASEjF1hu
 JLDX6Y6ybf8pF4Oy1xI/iCvmaZUV4uAKSg1BfvFS4spTqqvLGRc76GQcXv2eqOsUy/Wy
 Tbvs/9MQh2TCOC4GC6IVXsqRYRBAqD7autV5+xAIKZeTwA0piV1cfT2mFA1xLNASq7Yu
 7gBdC3kHXFSmGJOtU+2sZgSZEhIXb4umHCnCxtFQ3yLVNdxDiq2xM0GAWMkyae/3ntv5
 rKCVAnGhrJ6FO/gPYYVj76G3+xQ2LnukLyKA8946F6qoD3kxUDxLcqGvnBCdO9HTGfdm
 3U/w==
X-Forwarded-Encrypted: i=1;
 AL+hErGFJL39T5uyHez3Mgz5m7+6KW2bAT1h3ZbNWpDy86Nir1y9PPnAfK57oisrfWiZ8JFEnVBK+zS20V1H@nongnu.org
X-Gm-Message-State: AB4q+uEdFGOfFNHLvCH12byKuw2t6nrQf3g/4QA7aJxSOh+KtXKzHkvI
 4YZdkLuR8y1FqzpH1EhtRw+6oGKc6lIL1WLPP0n2yJMPOXp+evn/QRplE23/7VUXuu8=
X-Gm-Gg: AZFdTZedkL7Aunbo8435WqCxhfQiyCxzF4s4282A7Wl9/xtuxgfpW/MDxS1PQfp8SUL
 5IaA6THStkXsaL1A/br4E1Opf257x/WJiTxmUb/UK2YrCLNkw1fDPOl4bTw7DBTMjv+OTpphuHZ
 QR6ufmPdaM2o3fCO3NVjjoPSxVIlhZeHcMsO7zufzL6h9+TiAweeATiXNj3PBmqE7dO4k0wqBxS
 YvF3mWTMe2WZAZZHErlPVM7OleiF4HLD4LWRVIaV0E6GzcTuwL8VXloAdeJPu7u4jinO/hNd6+M
 VQeQFC9e8puVfTA7h4k7PSia0yPndLJmYcizyHd9fbOzWR+oV6S31BPfNmmMEqeO3orUuI/HztV
 xw9Xog9tqdg0yDuGpiy7FbyQgQa9Tgjw+6qcod/lfSOSyzPvcLsvloiIcWmf0xTkDzFeJzConf4
 gNg+l9/Fh9AugKi5TKjt+gmBc/bCUjbYCPJKWdhxnWDdvVdlWkBcf3T4QHDL/ulErpw26+Mjh1b
 kTRztvEFm+K3/gOxhyJHrW8k8/G6SxJP9UjmN82yY7kJNRoymN79GMi8cw5spgVlrmBQSN5viRx
 D4tUY/t7vCQfoGBY/+PUWy9/hrwsnBXtfQe7qu+wuQaPpHCsWoCPecbSgtqEyMwrJy/7mw==
X-Received: by 2002:a05:7300:6917:b0:38a:c571:98e0 with SMTP id
 5a478bee46e88-38b27877a58mr127509eec.25.1797895618179; 
 Mon, 21 Dec 2026 15:26:58 -0800 (PST)
Received: from [192.168.10.140] ([180.233.125.199])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a9a36374fsm27582727eec.16.2026.12.21.15.26.56
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 21 Dec 2026 15:26:57 -0800 (PST)
Message-ID: <e95eced7-124f-4354-9bbf-3b37bf771cae@linaro.org>
Date: Tue, 22 Dec 2026 10:26:53 +1100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PULL 0/5] NBD patches for 2026-12-21
To: Eric Blake <eblake@redhat.com>, qemu-devel@nongnu.org
References: <20261221190223.3230085-7-eblake@redhat.com>
From: Richard Henderson <richard.henderson@linaro.org>
Content-Language: en-US
In-Reply-To: <20261221190223.3230085-7-eblake@redhat.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::132b;
 envelope-from=richard.henderson@linaro.org; helo=mail-dy1-x132b.google.com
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

On 12/22/26 06:01, Eric Blake wrote:
> The following changes since commit efd08ac5564fe63c1ad0a0362dcd3633e6261e0b:
> 
>    Merge tag 'pull-tcg-20261221' ofhttps://gitlab.com/rth7680/qemu into staging (2026-12-21 16:01:46 +1100)
> 
> are available in the Git repository at:
> 
>    https://gitlab.com/ebblake/qemu.git tags/pull-nbd-2026-12-21
> 
> for you to fetch changes up to 8ca8640507e7ac8772f14a002c54ea92271fc084:
> 
>    iotests/041: add test for duplicate job-complete with throttled target (2026-12-21 12:40:31 -0600)
> 
> ----------------------------------------------------------------
> NBD patches through 2026-12-21
> 
> - Guillaume Vincke - add x-debug-query-nbd-client QMP command
> - Eric Blake - reject tls-authz without tls-creds
> - Fiona Ebner - improve iotest 041

Applied, thanks.

r~

