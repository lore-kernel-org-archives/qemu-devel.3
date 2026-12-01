Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C84DE606A31A
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 22:59:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=jzRie85t
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYWoT-0005LB-JE; Tue, 01 Dec 2026 17:59:05 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xYWoF-0005Ja-GO
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 17:58:55 -0500
Received: from mail-pg1-x531.google.com ([2607:f8b0:4864:20::531])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xYWoD-0000uH-Ha
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 17:58:51 -0500
Received: by mail-pg1-x531.google.com with SMTP id
 41be03b00d2f7-cdb9f760337so6598469a12.0
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 14:58:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796165926; x=1796770726; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:to:subject:user-agent:mime-version:date:message-id
 :from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=umB2W+oN3rphyYcEmY2GaiBabUDiQWpMimkfDLmdJto=;
 b=jzRie85t8gNpdV+skDD/DMdtPFwAXdCK0t4QFAiHbV5w+JlRIoqU/vk2FPW/5i9+RA
 2z9fPetXrwdwq0MgDjh+A+3kjkNWxKW7Kb/3SCDiHUqVpUsA0rDSgslvuOmNSpwdjAsO
 JnvmTv2rOf9ZMNwSBfvlpsl3A1o6HCvaKw9CjBwpWklKp4IY9naS+aonvJDAhPWkT9I/
 91u3Egol08lH/v55Pabptp72xRbjToCeS9ZqHoqmnP4eJNi9I1OpAJfWG/4w93I94hT2
 uLPFBbwZYXH4IWrJL8sdFMot2tlrre4IPMsE3isCGqrt47hxLsLR5eo26bu0aSpUtYBJ
 +Pcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796165926; x=1796770726;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:to:subject:user-agent:mime-version:date:message-id
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=umB2W+oN3rphyYcEmY2GaiBabUDiQWpMimkfDLmdJto=;
 b=upGX9WbdIJCQWI7W4RvOY/VEx0rKgm64BFN+IRoh6qAP5NBmXHIUjZqR0YJArzEv8j
 Sh/GlS+mbV4Kk6bjE40mTlU5sqWYXD+Cov0TxVarx482B9IKNzSqRCO6m6/j/p0R4tFn
 aoDz9WiM7GqCb7QK6wZKRlsW+vId6sJOlfnOeSK/E7GMOY3PFrJ703wKhgW7ODGv9lyw
 t58Wq12V8gV01QgfffppmeKGJP3YcbnRtJ0GCX+DtmYijluZQwNzATMMdgP8e+dJoZ56
 poTlTKYhz7QjVTdB7Pvdyu3C1TAOMUDrF0q4i0aOTq3MnbeRAOTiblrFftYZuFrqlzpS
 uRYQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFcGDGZFc3aUmb6Tl5rOZUQo4eAty52RkbCa+W98OvVlTLxoJ9uq9fXSnsmIkbGzBM0rB3YgFMnEMys@nongnu.org
X-Gm-Message-State: APuU4Z9goos8uy6ispHFgwZqJy34te85iddFD4aU5/tckJaz+mFQPo14
 8r1us824P+SqlCd/1VzX9poqqGI8+e04ShoD7E7ddJYT+Wq4P3cLn8J6grSFaEChSic=
X-Gm-Gg: AZFdTZe1u+BKs68Aa/oplwKtpxFUwxHC7bkFY1maGw0iCaD1TMqLaWxpI47ZaL3jqZV
 /A0+u2OebAMFci2MyOCERA1U9lcHuF9PF7lwL6OrFZE8VilLXVj4LMYsFmwdkaxkfr+i1o2MtYH
 nXK6MuySB9C71w8bT/b9L65XDmlkYxUl60m0zMK3OUpBqy+JzJwLsKGlOGEVM4VoBVJf46xfuqG
 TIJ+P9/0/sb7/zRGRshtJ5rvnTzhzAeHEHIUFbuwyQXbBYvS2iDKEGOnqdy5zZn1OaP0k9Ut0ZD
 va+Um7OYLFi3QorxRSK1/4tqXLiwwwcoD5W1wOWAErW/a5MO2wU/JZJsembVI6AQ/ZhvSIEId+5
 TR0c3UWCigvQ9tF7YqI046ePtqUyYWBhwwvqjFWw2MNOhwyzvXddEzPKCai2GdXQBEhMb8m97wm
 QpTOuSXBLVjWCUbVpS1olkc3RpwGtzQzYyu4geD4fiHa8W8ALanTaHSSShwINrnIeiVuuuSbPvu
 GZkUGNiAvaFlHEFNCK/QkkMcjjFVu1BQZ2Z3Kvc2oVyDYemAMGNlSn19oJ4UbG63JXnyTonWVmO
 M+PyLZpUVzGKwYpnjczK6zinRewDhShQ06xALKavNgB/Siu7nIpXl6vEQQH+1ksV3WZpLQ==
X-Received: by 2002:a17:90b:3b8f:b0:3ac:b3c7:de04 with SMTP id
 98e67ed59e1d1-3b41c95f0e1mr26547531a91.34.1796165926255; 
 Tue, 01 Dec 2026 14:58:46 -0800 (PST)
Received: from [192.168.0.4] (174-21-68-150.tukw.qwest.net. [174.21.68.150])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f03f0c1f42sm190423665ad.25.2026.12.01.14.58.45
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 01 Dec 2026 14:58:45 -0800 (PST)
Message-ID: <dc83fcdb-a41f-4e5c-98c2-54788dfac930@linaro.org>
Date: Tue, 1 Dec 2026 14:58:44 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PULL 0/7] vfio queue
To: =?UTF-8?Q?C=C3=A9dric_Le_Goater?= <clg@redhat.com>, qemu-devel@nongnu.org
References: <20261201105224.175168-1-clg@redhat.com>
From: Richard Henderson <richard.henderson@linaro.org>
Content-Language: en-US
In-Reply-To: <20261201105224.175168-1-clg@redhat.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::531;
 envelope-from=richard.henderson@linaro.org; helo=mail-pg1-x531.google.com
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

On 12/1/26 02:52, Cédric Le Goater wrote:
> The following changes since commit fae886567b48c672977acde6b775dd7e2d2121c1:
> 
>    Merge tag 'hw-misc-20261130' ofhttps://github.com/philmd/qemu into staging (2026-11-30 14:02:58 -0800)
> 
> are available in the Git repository at:
> 
>    https://github.com/legoater/qemu/ tags/pull-vfio-20261201
> 
> for you to fetch changes up to a1fbdb9361f11f2cce2a253f3816a6474af155d2:
> 
>    vfio-user: block migration (2026-12-01 09:36:50 +0100)
> 
> ----------------------------------------------------------------
> vfio queue:
> 
> * Fix clang 23 build failures
> * Fix a crash in vfio/pci when the host fails to assign a BAR
> * Block migration of vfio-user devices

Applied, thanks.

r~

