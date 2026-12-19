Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D89E0606A32F
	for <qemu-devel@archiver.kernel.org>; Sat, 19 Dec 2026 05:22:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=M3waaNL5
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xemta-0004nr-5Y; Sat, 19 Dec 2026 00:22:14 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xemtT-0004nP-6K
 for qemu-devel@nongnu.org; Sat, 19 Dec 2026 00:22:08 -0500
Received: from mail-pj1-x1036.google.com ([2607:f8b0:4864:20::1036])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xemtR-0004CJ-D3
 for qemu-devel@nongnu.org; Sat, 19 Dec 2026 00:22:06 -0500
Received: by mail-pj1-x1036.google.com with SMTP id
 98e67ed59e1d1-3b567ae3d54so1435202a91.0
 for <qemu-devel@nongnu.org>; Fri, 18 Dec 2026 21:22:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797657723; x=1798262523; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:to:subject:user-agent:mime-version:date:message-id
 :from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=E15u6WRzyPomCYYA3nR3eviMm+TbBNhYSTlNQJdNii8=;
 b=M3waaNL5NswAj+MHN5PevFAu8BZW+99uuze4D+RjX8m9OtOAko/8h6aw4Xk383mnPW
 5oyW1odZkWkRwqNZ8xbjEM4MeA3m57qhmZjE2+ztTTsnr+8O/YK9mUMV8hprCp9nVpLR
 5AeQnROSTK6KH7vo/jNozcFK9WfQdm0LtOTxilyoJcBv65KAEYe2ln7hM4C/606obNYK
 gAEi3WoJn71cHsALFM3ddE4tN476NyBhl/pS7ZmYQHvP41ubx9vbssdeffGWKu8PFB3w
 fqVhgG23TBdP4i0Zye82afw3ofNmpV0/qKJGYp4m0ZKXeIOYxc0WVA/0v6fMdroeLk3n
 gS9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797657723; x=1798262523;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:to:subject:user-agent:mime-version:date:message-id
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=E15u6WRzyPomCYYA3nR3eviMm+TbBNhYSTlNQJdNii8=;
 b=OMedSg+U61eshKlr3x65rCCjrGGCW3usZrbSgWwhhnqZeE0VXCJeVo9eljW5MiAPWt
 h4Y6LmywZjKQ5w+tn8dpKeM/1E91UpKPc2A5L4cIr097SsP7c6a5aT6NgPksLxaV/Gu3
 xF1JBsj6RhBvRVeDFdYrGpX51Rx4yFluX8lte98Bcn4g2HQC8gbc90FMKaXbhb0Vomno
 URe02khSQ+kRvv9kRV7RPzKCEn9WcFt32GD5j82s5j0nzLs9KLpZkRx0VeNVAT+BEXAG
 V94PcO4u6GNMQaWyP8ELYbC7deqaSg9/OzjoOPaIGyGDJnm6BiQjJN7dC57Wb5Wg5JNE
 wvyg==
X-Forwarded-Encrypted: i=1;
 AL+hErFGLfc4nRrK4lYPphsn8dxpEdYHTXgf+rx8uzFLzWQ06/4/S0RMZ74RiV9frLyo3+aqvCNIjpT6q+r6@nongnu.org
X-Gm-Message-State: AB4q+uHib+JrU7tGGo8vcJcGFmX8Pw0Jpppp92cI4tkAtl8AKwxjW5pZ
 DHiTUJWhKbpVAcpex+MQ+xdYqrFBJTGJ9KfHIiVPPQW+oSxmTB9gs3EcOnWlO8GO0KQ=
X-Gm-Gg: AZFdTZfMA6uCdxWwiJBdLYqhCQ/Sg/BH6B/18MxxehP+aD6OI4JTd+GO1l43YK4yJ9P
 l7VxNywEFF6JkYHU6Sop7ltHEVGfC4gx37MOUlFxPoIKRzpt+BCer9bVDVKIumGO9/rq+4RHBSH
 tKW7q5Lstg3wRgSk+Lz35cYhwUAwrWimvLuScrg7lv1WuZRCGXuMy4JwalqA4VHjAhrKNCAAhOp
 AVlSOBlkanrjTXFcxJTEnKA2y3OcIYSmmNnZXjT0aJZ57yjSaudlXwihNi+RT66YCh9Us1LVbbx
 /ymZNx/zu3dPfqCCx72bceSLGrWpXb4YyLKrR1iBcrKmbfidpLZrXVyUAUKLNAQq82QA4ege6NG
 KfdT002Q4Vko8y8iU3x7HIZOSlXzg+z/i8UzTn+9EZ3Je4D9k+JJb0p8hlmh0Hyd5mRjnLKlQ8h
 z66Z0xWuIv3vGT3Txnm564RtdZqAZoF2RYAGgXaKqbdnVY994P6hR0crPNFhrknSD/gRwvoguum
 ehiH+b47V4S58y8ZSF0M80NB2kYMxeCh+jqGPL2QLRBcBsaHUMcIcMIt2YNoXdfjrQqcir3Ojwt
 Qbu/1qIhN3vhN6Pz5B+ZVSPq/BloYO+8mI5USyDL+mvbIdHa2dDGQXl5BYGrUa1QI+L7CwsmvRU
 md4Qidg==
X-Received: by 2002:a17:90b:5626:b0:3b1:2237:3c93 with SMTP id
 98e67ed59e1d1-3b9b69000fdmr520904a91.18.1797657723372; 
 Fri, 18 Dec 2026 21:22:03 -0800 (PST)
Received: from [10.40.4.77] ([203.56.80.46]) by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b9b0873efbsm1137161a91.10.2026.12.18.21.22.00
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 18 Dec 2026 21:22:02 -0800 (PST)
Message-ID: <e86c0e2d-e6fc-4b8f-aba4-62dac1c3d578@linaro.org>
Date: Sat, 19 Dec 2026 16:21:57 +1100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PULL 0/3] QAPI patches for 2026-12-18
To: Markus Armbruster <armbru@redhat.com>, qemu-devel@nongnu.org
References: <20261218125946.3751674-1-armbru@redhat.com>
From: Richard Henderson <richard.henderson@linaro.org>
Content-Language: en-US
In-Reply-To: <20261218125946.3751674-1-armbru@redhat.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1036;
 envelope-from=richard.henderson@linaro.org; helo=mail-pj1-x1036.google.com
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PULL_REQUEST,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/18/26 23:59, Markus Armbruster wrote:
> The following changes since commit 8465b64f4f8c626e28d9a89373e4c9243ccc4be4:
> 
>    Merge tag 'pull-qapi-qom-2026-12-17' ofhttps://repo.or.cz/qemu/armbru into staging (2026-12-17 23:43:57 +1100)
> 
> are available in the Git repository at:
> 
>    https://repo.or.cz/qemu/armbru.git tags/pull-qapi-2026-12-18
> 
> for you to fetch changes up to 404cc2469413d2cfde5281bc29b57521546b0be6:
> 
>    qapi: Fix memory leak in string_output_set() (2026-12-18 11:39:28 +0100)
> 
> ----------------------------------------------------------------
> QAPI patches for 2026-12-18

Applied, thanks.

r~

