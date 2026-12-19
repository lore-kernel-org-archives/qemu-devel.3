Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58EC5606A32F
	for <qemu-devel@archiver.kernel.org>; Sat, 19 Dec 2026 21:13:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=QHCmvxYU
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xf1jb-0000M6-KS; Sat, 19 Dec 2026 16:12:55 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xf1ja-0000Ly-9Y
 for qemu-devel@nongnu.org; Sat, 19 Dec 2026 16:12:54 -0500
Received: from mail-dy1-x132e.google.com ([2607:f8b0:4864:20::132e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xf1jY-0005xL-Ne
 for qemu-devel@nongnu.org; Sat, 19 Dec 2026 16:12:54 -0500
Received: by mail-dy1-x132e.google.com with SMTP id
 5a478bee46e88-33bf40b0c8bso7613554eec.0
 for <qemu-devel@nongnu.org>; Sat, 19 Dec 2026 13:12:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797714771; x=1798319571; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:to:subject:user-agent:mime-version:date:message-id
 :from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=/pWpCgN32v6YFig1Hoo1d83ETF1IdhoLYFn1Fo28/Ao=;
 b=QHCmvxYUPAtvr1VlBLpTbXVrQg6oLDCXZjaLrfUA7GaVVVCzjZdCZ2XqRHzZ9HUNSF
 kbBELHQUyCCwC/hBCNT52Iaoa9hLg5U0NOZ1xIWst6w9yk6d9sRpwq0tjc+iiu7tdyUu
 eDc45ESqicGH08zMQqSCQDWThTMypIxIlmGJNGbXo3G0EAKQIwXigK2J0CFhfKHbLtjC
 iQ11kaik6BH+HcgfNA2WIGGQR7BL84SOb2G3Po3A5gWqXiacBxpwpMqzQOmw7qFcfHL9
 PVamrSLnBGJmngOzD2rIMNHE+0bk2FcBG7iyrTQJBw/v8EE+aBBSc5LYJrt5UuiN35tH
 m5cQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797714771; x=1798319571;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:to:subject:user-agent:mime-version:date:message-id
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=/pWpCgN32v6YFig1Hoo1d83ETF1IdhoLYFn1Fo28/Ao=;
 b=oeLO/o79slPYnECCnZtX+/cqCBqKKMBIwUNlcxyj4fgveAx0d0bBlsmCXsVfqucp8s
 xP8kOe3Yl2MnO0lxN/xU7X63H87N6oXI42UIUpB7TXO011/5hbAf9U1+O4wUCZ7j3iHC
 +ZFcBVo7+wr1vAf61TT0ptPvSX+xQm5fLIWmsV3JAPIGl2EcYp/7eozl1tmXXQ0IfXGm
 +x/pWgZdfduFSjmRxEVMRwjfqIBTydWsv7OoYD1HhDeZ4eDMDJeXczTQbVzGaTec+06/
 Whh4wMaUAI0t36NytF48VqjYRQk6AgUY+qSOHchqf0oQQUEMYcvuVLIOh0VNy68oj4LY
 3NMQ==
X-Forwarded-Encrypted: i=1;
 AL+hErGeU8q+l+B9aXUsWSNldt/NrRq16bdtA6MXVLyGK+GjNAb5WdwzhCvXXYTRwM7jPaO6iSH4G8lwJyHt@nongnu.org
X-Gm-Message-State: AB4q+uHrIL6KXyEpWxF8gbR5hkq6lvXoaAahK1fTRbz+yiBHij1LqfyG
 Nw9f6JVlCT4fk4IMw1m272hLEavdOw0DzOuRUWfMwmgt9NWbiAoKYKnhPk+ccdE3FJk=
X-Gm-Gg: AZFdTZffGI3dlaHlKvCHbZebcKYlbl04xk90EcbFCFkibOKi0a7S33KD3qA9Agj9ndY
 0ByeC6cQ9Cb3On6YeOUPSGq6LTUWwUXm7afjvK7yw0JqeRE5xnAb+ixYOvn4klIfXkpCpRlEp63
 8TIeUcLXVZGTs0ikM72uzCXVFqZQaO4lJ6mQDhr9H9TloaZJZWGWUn7F6lmAQ2mCasuehoDhIqf
 xFDz3QElfRenL+oKC4lSwWKaQ0SPzdNO5NbjGwD7uu1yslz40QcNoK87OEPgqtlaUIIWNcZcSrc
 dIBdvmU62VCYtZAxH7GrIkOpFoe83oeRu7MCKrzVjoGrc2F8TYsDq5ybjJjTIA1c8TPyGxjPf/v
 4tfNkrvX6/M4sh45XjZesVn1entHgLbd/aMgtRXxMmn5PhcuQFzT4tb+/a0TZOINJr6ysdBDU5m
 NJu1M+hu2ggo70ppDxiPTeDQua+QmfZVkdBM6mMSgNP32Ze/2EL7COBAnotyMhRYzSBbFRTXRd3
 QqZe5uGjwJm1i+HWpYcedTKzor8P0KBPijAAMh9uYBuj1yy7Y8sV6OtUbDwiAEDvuN688RKpn/9
 D740zgnF09dMXli0JXd0SKa9/ifhQiWkWrTzH8FcyQ5sor02LwisKDHJ9jDadUFkrOG1QlYeVcR
 SzVL55G0gyS+KibM=
X-Received: by 2002:a05:7300:6d2c:b0:38a:3d57:ad5 with SMTP id
 5a478bee46e88-38a9cf41fc0mr3882690eec.11.1797714770692; 
 Sat, 19 Dec 2026 13:12:50 -0800 (PST)
Received: from [192.168.10.140] ([180.233.125.199])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1c15eb45204sm9010107c88.6.2026.12.19.13.12.48
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Sat, 19 Dec 2026 13:12:50 -0800 (PST)
Message-ID: <a7d2138e-2cb3-4bf8-896d-f58c7c3cd785@linaro.org>
Date: Sun, 20 Dec 2026 08:12:46 +1100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PULL 0/3] Qtest patches for 2026-12-18
To: Fabiano Rosas <farosas@suse.de>, qemu-devel@nongnu.org
References: <20261218204615.1113572-1-farosas@suse.de>
From: Richard Henderson <richard.henderson@linaro.org>
Content-Language: en-US
In-Reply-To: <20261218204615.1113572-1-farosas@suse.de>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::132e;
 envelope-from=richard.henderson@linaro.org; helo=mail-dy1-x132e.google.com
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

On 12/19/26 07:46, Fabiano Rosas wrote:
> The following changes since commit fed0d8d56bfb507efe66c757cd0b8e41dac3e61f:
> 
>    Merge tag 'misc-next-pull-request' ofhttps://gitlab.com/berrange/qemu into staging (2026-12-18 08:36:06 +1100)
> 
> are available in the Git repository at:
> 
>    https://gitlab.com/farosas/qemu.git tags/qtest-20261218-pull-request
> 
> for you to fetch changes up to 6b6f6f4943e17bf783d8a0c30b0bdfa96facf89a:
> 
>    tests/qtest/virtio-serial: exercise console data path (2026-12-18 10:41:17 -0300)
> 
> ----------------------------------------------------------------
> QTest pull request
> 
> - More virtio-serial testing
> - Performance improvement for qmp_fd_receive

Applied, thanks.

r~

