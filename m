Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1EE7606A322
	for <qemu-devel@archiver.kernel.org>; Fri,  4 Dec 2026 16:35:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ftp9sjHZ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZWEx-0003YX-9O; Fri, 04 Dec 2026 11:34:31 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZWEv-0003YG-Rx
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 11:34:29 -0500
Received: from mail-yw1-x112e.google.com ([2607:f8b0:4864:20::112e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZWEu-0005Xe-AL
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 11:34:29 -0500
Received: by mail-yw1-x112e.google.com with SMTP id
 00721157ae682-8b4c685c751so9641887b3.1
 for <qemu-devel@nongnu.org>; Fri, 04 Dec 2026 08:34:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796402067; cv=none;
 d=google.com; s=arc-20260327;
 b=d4sbKB97z6epzZrGmONmKqZ1gM55mcpIKenOOmNcu4NBLTu0vu77bkchng/Tjc90n2
 tTCCQBGsnBY8p2V9hRP2DSdOyyV7ueAsQDWtmFQC8GlKs7LTcnanW5gp+U8kiC3CTqql
 aStLsgYVIBOXEZqtUGlqk4+tw5v0BoAX0Um+ddH2WP7X8vbsUuEAoq/9K3rfF0TWJavB
 EuRJXAXDXsQr0JLGZFDpZmVHf2fZxd4FuDxP/8bc1qfgLKB4CrGPEMT3rHQnhGptiHxI
 yb+uoeAI8EDPi7lDQjk/vyUBPagGsKufO46AWLbJwTRyDu8uGT2lBbzaTr68RBfCTw90
 pl+Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=TcE/6BPgxkreFdGmJ4mp5a5GEr0Phi12XCLIcsvZTOg=;
 fh=lxI2Bx3CVR8PTZaejpEtrqtSOLJZgzKLj43weH0Zn+I=;
 b=JlDDvp8gZ4wU9fKbOuYN/k9iBTUv6xe4ttuExnSzn8u3MwXoPy3aNKs7klMF2idSbs
 Lc3mgC8EKZl5UMiOxHnEzDB28/P7m76VKollQ7L0RhaXZ1x8VlxPoCa2A+tBibICDVnf
 G8xoDEVgqXU4Cldt7lD0ZGuaKEry0PCeMAS4PMQOBRQ2Xva7yg7e6biy1WKE2tWAZOp1
 FNwuvNbsbcTI9ofZeICQoHJi1ynkQVyjSs2pwcO6NZjZvY72wDc736w//hh+YGBHscoJ
 R4qey4hUiSb4lnmG3UcQl7uMxNctHx50FE7fSUmk3CjWNgHbBLdrdV6ttMT/rvLgryEA
 8UZA==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796402067; x=1797006867; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=TcE/6BPgxkreFdGmJ4mp5a5GEr0Phi12XCLIcsvZTOg=;
 b=ftp9sjHZtb6pC3WqxA4HgjXgThPM6HbA0JpDmcZtpffaULwJ2Xs//EIEsReq9LE2jz
 h976kBb0+9nbdA+9NV2EL6v739GF1F20guEgT9ZLh9E+mYcDG6e0UIfIWTkHDzC4SmQa
 LML6C0ILZ48NhGIlkCcVijvRlHzZF19LWiQTtzdWM41ggDEhkO4JPw+SK3l+SZhAAHFP
 toMSjjPt3ND4k8Tmy3jfO3aKB1sFfJAv8SpifIx+hIYKxl8L1J3C2S175a1vSH8fsvgB
 Axqn/L5//Mkw9cZCtPmy8vIKq9n4hobxtEvUGp9rUxjW5P3aauh8ZLN9htXfQ4xQSTqL
 QoWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796402067; x=1797006867;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=TcE/6BPgxkreFdGmJ4mp5a5GEr0Phi12XCLIcsvZTOg=;
 b=lSTDq3Lp3UXocEMX125z76U4KVcvAgVEUATo8vKC1cIgdy4P7yLfAxdaIE/vcDjhw4
 mXx5WS1sGSxhZtXWjFSCAQEEDXGmDfuLEP3jDd9Cnp9hjNdrdZZU0MUAcD39KGDKb4hr
 I2gkFR54c3XEdWqXEUNBaWAZvjVGGgKAQz2kq5GtAuMFd30DNvdYolocoxceqf/upajn
 bUJtTOPAz9d2R1dvjreSDjcm5KSPFP9iqjQQQHm1buWnla2M6+tvE/vSzv4QMaz18ZmT
 yW2vqy7yg3O0PyP7QxnzLinKezfK0WSXc9kXg3jhb45HqmlarTAJ+jvZmPOfR0vegiH0
 7C4Q==
X-Gm-Message-State: AB4q+uH4VlAMBOD10eZsqdtCY8Jqz9zAAOLtl33n6usLTxVLQJm2iR5a
 sI/eNBguBhz8FtXvkNvB7P/M77tPJUKdl6lQTRBirfvvKzSw4nQ6L8W93YXjBI/DobAllC0Cdn2
 /9uIyzcEUaFozZOnAbmeU+EXctpyKkNC09AfZgGjRfA==
X-Gm-Gg: AZFdTZdhwZxcXg1jBbkGbShUXi4PimRl6Ka0FyIc/fr5L02q3cClnYGZZz85sY854OE
 0kM/oZVJ/oz2bxTvE7SioMF0Iw6FpvP+doGIJ7h0ZPuoFGb8RcYJS2VF3ULdo+/LZSXgigSo3MR
 LphKYhcfFqbxX2vqu4km8KvrKEg9argBgZkRK6dSep1L+IajEypZQohKQpsSqAcMCjry2zGCRfn
 osdcfcdwAFOWRQgKuZTEOx6iCWhn3gnJ6++FCvBxcWCXgoF8OBfiwOMgJ7CZg+NC4EFf7mdbVIL
 y0SWeL/1T+wxMnPpe+VZ13mlwWiV5j8JHYbqjI6ogtMg+S9I6yNy36GebTPL6sqUdIoOgnS3KIl
 Kb6uRhB9BrSgLD0bJSOVmd4bBQieW3sNzzqB9hpZzcsK0/EU2juaiSpatzWjzKxcnxfe67G6c7/
 JaX430nT66dlP0rEsFD6wU
X-Received: by 2002:a05:690c:6981:b0:8b4:d554:3245 with SMTP id
 00721157ae682-8b660627b56mr12028717b3.26.1796402067030; Fri, 04 Dec 2026
 08:34:27 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261203111055.3402076-1-boxzxd@gmail.com>
In-Reply-To: <20261203111055.3402076-1-boxzxd@gmail.com>
From: Peter Maydell <peter.maydell@linaro.org>
Date: Fri, 4 Dec 2026 16:34:14 +0000
X-Gm-Features: Aa3M54qwAv3KlW7xW7R5fjhUikp90B-6iU1kBym6d1fR0jv9eJ9X_JZ_11KicEQ
Message-ID: <CAFEAcA986iZyUyxV91c7+ih43r8cOm7e00kByi67hn_ahCDG1g@mail.gmail.com>
Subject: Re: [PATCH] target/arm: implement Outer-Shareable Stage-2 IPA TLBI
 instructions
To: Xudong Zhang <boxzxd@gmail.com>
Cc: qemu-devel@nongnu.org, qemu-arm@nongnu.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::112e;
 envelope-from=peter.maydell@linaro.org; helo=mail-yw1-x112e.google.com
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 3 Dec 2026 at 11:11, Xudong Zhang <boxzxd@gmail.com> wrote:
>
> Wire TLBI IPAS2E1OS, TLBI IPAS2LE1OS, TLBI RIPAS2E1OS, and TLBI RIPAS2LE1=
OS
> (plus nXS variants) to Stage-2 SoftTLB invalidation handlers instead of
> ARM_CP_NOP and place the range encodings in tlbirange_reginfo[] per
> Arm DDI 0487 =C2=A7C5.5.2 and =C2=A7D8.17.6.1.
>
> Resolves: https://gitlab.com/qemu-project/qemu/-/issues/5093
> Signed-off-by: Xudong Zhang <boxzxd@gmail.com>

These changes are both correct, but please don't do two things
in one patch: "move TLBI R* to tlibrange_reginfo[]" and "fix
things that should not now be NOPs" are different bug fixes.

It would also be helpful if you identified which commit
introduces the bug with a Fixes: tag.

thanks
-- PMM

