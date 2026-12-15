Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDCE9606A322
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 18:03:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=K5PxmFgb;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=PhNdK8nN
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdWrV-0004Hq-Oo; Tue, 15 Dec 2026 13:02:53 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eauger@redhat.com>) id 1xdWrS-0004HE-9W
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 13:02:51 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eauger@redhat.com>) id 1xdWrQ-0002SX-GL
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 13:02:49 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797357767;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=KRBjfkLqZ0SEuI9PGJZ7FpAWsJKWc99XLmaRgYgD26w=;
 b=K5PxmFgbDb7e9XKS7aDrho3dfaqnmsCIsefpViZJDMPfvg62BMFGVBJkFY2z8Yndx9r6ks
 +OwNoa0Sfp4Tj/BO1WWZnEpmyVkdAtt0cmBKJduAhHU7ZbtbSnfNsDk/miEhbamTB/dbnp
 2yyCv5aPpr4JA20vr82wNKOrMpuUa44=
Received: from mail-wm1-f72.google.com (mail-wm1-f72.google.com
 [209.85.128.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-157-HpBk8CkQNTehco06pLXp_Q-1; Tue, 15 Dec 2026 18:02:44 +0000
X-MC-Unique: HpBk8CkQNTehco06pLXp_Q-1
X-Mimecast-MFC-AGG-ID: HpBk8CkQNTehco06pLXp_Q_1797357763
Received: by mail-wm1-f72.google.com with SMTP id
 5b1f17b1804b1-49953abe51fso8695935e9.1
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 10:02:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1797357763; x=1797962563; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=KRBjfkLqZ0SEuI9PGJZ7FpAWsJKWc99XLmaRgYgD26w=;
 b=PhNdK8nNeMiuupss2NvRWouRj53ByAID9Bn2IXir/kV7zKRN+T+tah/Y6IKU1VIF7+
 5cSeo1h1HzP9YT4BMX2v+BV4FT1jM8rNm5u2Z4c4ZHHWqsAHf1NDO0TkPkPszUmA2Znp
 zwL9N9A/VvWmGZaD4waP16F3qoSARs92+M1k0B99KK/bnv1hIjektZ8l60RAUlaATg7c
 2dtQsahc2jq/cX3FjkIygZbxlc6m64U7DqyAiyQq0kS1E5G2v2tI6WEnKChQ1Wg0Alo1
 zAGYsQoXj1kSCNlvNOS0ME05P8sihGwskS1uhKvjk3khQZ0XDuUtfjwMGgQArmmjRTfb
 bC9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797357763; x=1797962563;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=KRBjfkLqZ0SEuI9PGJZ7FpAWsJKWc99XLmaRgYgD26w=;
 b=GtBjiGZjiB53O9x7994kyKgexShItS08X4CDhQni/2uxaGwC7/AHMHfNj9UEinDl9X
 ovptIHT3QyIVtphwVtlY2i2hprMu0aINh69MKOJt9SgKun6nzI3hCQkIhQazuMy9Dvco
 TrJE9WHYrn1PNokkupHFRUyXKjDKVeASatvtEY8Z2TWzlO4uE+Tlh3ef2NI7Fb5upokf
 uo/FGp/gEeJI1aqooTQG9rwgSSlSPea+XX+f89w7d9Ov+a5fDDt11rUfqNUvyNs3bcpw
 16n5BQn/bWssA1YQ2oxBHGOtMnRZfbhm40i8u3fRiwbbECKBlrD2w6Vo0bSN3wUu0DJ+
 vITw==
X-Gm-Message-State: AB4q+uEaI4y1eBMJUgWpNhgHE+Cf3L73DA3fPlGEMiu08XDG4Y6ThW22
 /sLcR1+tm5PVt+yOrxkpPxOe8VKL0TTFuG77aoYgSjV/sbRVrJAFCusjg9UFG0i2HArUJgT/kZK
 uA8AW6cfS2/6VBNdEOwOiqSY0KotmDvsW1xMo7v47xWDodk2Hy2H19U0l
X-Gm-Gg: AZFdTZdXIBSErAoJIOHP6R2bh+RblwYAJWA1XuaacP2BynHDs7W2NZuMhH3TjaebGi4
 h31ZVZJfh/EddsLcRQhhSikOtxK1jVU3FJJyobO7x4ko2uFH+hoAADerrEW8w4afG5doczdEE2A
 PZqDDOqA94oxboXMUcZ4gJ4WYmMAwGUY3ycjTNyZF3O4YP2brSq/GG4/yjJC9rAEhvXp+LFLARL
 i4bsaIL2742enwPbvH+G24JKiO4sOamaazEvVsyfKMiymvaGSQm8XYs9e7c2VTAt9tMKro7jyaf
 h/+Bn0NXT1HMHMLdGRH8lpQVQIsOBcKgaJa1rKicoSbCzERpZMtJNqvgJmNQTfg51v0/sGb5CIj
 qK6rG7DRmwH8K+o7z1EtpXBu4DC8JfJ5MJ5pvhigpVKXXgNcTuXDN73dlnadmcN2FfLDSt9CQZE
 aGZe5SNtjnrrtLXsM0u/ozQjYR2P4=
X-Received: by 2002:a05:600c:492f:b0:4bd:8fb0:86b7 with SMTP id
 5b1f17b1804b1-4bd92cd0ae2mr372475e9.11.1797357763391; 
 Tue, 15 Dec 2026 10:02:43 -0800 (PST)
X-Received: by 2002:a05:600c:492f:b0:4bd:8fb0:86b7 with SMTP id
 5b1f17b1804b1-4bd92cd0ae2mr371965e9.11.1797357763048; 
 Tue, 15 Dec 2026 10:02:43 -0800 (PST)
Received: from ?IPV6:2a01:e0a:f0e:9070:af16:8320:54ea:4bc9?
 ([2a01:e0a:f0e:9070:af16:8320:54ea:4bc9])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd9281aa29sm3968945e9.0.2026.12.15.10.02.41
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 15 Dec 2026 10:02:42 -0800 (PST)
Message-ID: <ba46ad7c-4fc5-4325-9bb2-95b5fcb6836a@redhat.com>
Date: Tue, 15 Dec 2026 19:02:41 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/6] hw/arm/smmuv3: Fix CMD_ATC_INV and register accesses
To: Tao Tang <tangtao1634@phytium.com.cn>,
 Peter Maydell <peter.maydell@linaro.org>, Eric Auger <eric.auger@redhat.com>
Cc: qemu-devel@nongnu.org, qemu-arm@nongnu.org,
 =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Mostafa Saleh <smostafa@google.com>, Chao Liu <chao.liu@processmission.com>,
 Chen Baozi <chenbaozi@phytium.com.cn>,
 Jim MacArthur <jim.macarthur@linaro.org>
References: <20261215034315.2845346-1-tangtao1634@phytium.com.cn>
Content-Language: en-US
From: Eric Auger <eauger@redhat.com>
In-Reply-To: <20261215034315.2845346-1-tangtao1634@phytium.com.cn>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=170.10.129.124; envelope-from=eauger@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -42
X-Spam_score: -4.3
X-Spam_bar: ----
X-Spam_report: (-4.3 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.523,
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
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Peter,

On 12/15/26 4:43 AM, Tao Tang wrote:
> Hi all,
> 
> I've split patches 20-25 out of the v6 Secure SMMUv3 series [1].
> These changes apply to the existing SMMUv3 model and can be merged
> independently. I've kept all changes related to Secure state in the
> Secure SMMUv3 series.
> 
> The first patch fixes the checks for CMD_ATC_INV. The remaining patches
> handle MSI configuration registers when MSI is unsupported and guard
> writes to CR2, the stream table registers and the queue registers.
> 
> I'll send v7 of the Secure SMMUv3 series on top of these patches.
> GitLab CI passed on the full v7 branch, including these six patches [2].

This prerequisite series of fixes have collected reviews. Please consider pulling it.

Thank you in advance

Eric

> 
> Best regards,
> Tao
> 
> [1] https://lore.kernel.org/qemu-devel/20261114154623.3599750-1-tangtao1634@phytium.com.cn/
> [2] https://gitlab.com/TaoTang/qemu/-/pipelines/3197207573
> 
> Tao Tang (6):
>   hw/arm/smmuv3: Fix ATC invalidation command checks
>   hw/arm/smmuv3: Make GERROR_IRQ_CFG registers RES0 without MSI
>   hw/arm/smmuv3: Ignore CR2 writes while the SMMU is enabled
>   hw/arm/smmuv3: Guard stream table register writes
>   hw/arm/smmuv3: Guard command queue register writes
>   hw/arm/smmuv3: Guard event queue register writes
> 
>  include/hw/arm/smmuv3-common.h |   3 +
>  hw/arm/smmuv3.c                | 151 +++++++++++++++++++++++++--------
>  2 files changed, 118 insertions(+), 36 deletions(-)
> 
> 
> base-commit: 20c0565dea3cafee2ac9f1e9e28b4ee2b1df7746


