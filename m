Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4020606A683
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 13:36:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kLrt8rAs
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYO26-0000Cl-GN; Tue, 01 Dec 2026 08:36:34 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYO24-0008WV-Gw
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 08:36:32 -0500
Received: from mail-yw1-x1131.google.com ([2607:f8b0:4864:20::1131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYO22-0003FS-4y
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 08:36:32 -0500
Received: by mail-yw1-x1131.google.com with SMTP id
 00721157ae682-8b4cd576f2aso84880187b3.0
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 05:36:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796132189; cv=none;
 d=google.com; s=arc-20260327;
 b=SvWzZ5IqBydgZp/1x4yFblTutDKYOgTsIcXAFbLNeidkhlSdj240CnO1L9cLzITUPy
 2XCDLXhVdaC5ON56qQucAiu0WWkRTLst83ruOmNJ8/eyFGeoXKcuW9OJNU17TwpkRTUB
 hUYZAlzuHnYmzcwMPA/PQzVVZXzQLX7T2m6bEnLJBTP7UaN2YLMQyz1fiRPZigeVH5Hh
 wWNob1NhoxM5RhoF9/dQjbh3CfxW7hfScvDUpHkLrfGkx1Fdra+RkH8Sc+dDIrqoA7St
 JDubxnl4jiBFujaYWdhJY0rcq6/GhysQkwizrReZnXUuj+K8+nkDRd8EJVGIWmfbhgwP
 2glw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=nA8EZaIioNY1KORuoJyFeU6qPDZDA+itpeK0D6rehb4=;
 fh=7k27nEIy1q8/1UeAqbuq9ps4/oa+CQt+Pmi0vqZ7geQ=;
 b=aB4X5AtHnHVQt3AV6XDCodx4z2TrcmICtO0fCjEoFMWHezIvKS/00O9UdU2mZKvgF6
 z4GhHcIjUVNqyoCl0EOSq5JOsfPBWqC+TRQ7DVznCtsa14eugAn8P33ZYFJ2hN6Bpji2
 mJShPvvmYaOkCmfk0sc2HQcJoap5f7S+Q2iqpzEon84DBwwykIWXeeSTB9a3ts4SzIAz
 ulgCIYvd4jm7LZyP+hAimbY9gTzUMywIn3g2R2r/ySJKIXtTtdlTo2+G2zUh7Zf7s9qa
 gj5XOhBCW+5AHdQAKSu9gvp+c4a/+jnfWodDi+uHPzuXTQBpo0+VAeX64DQBZpq2sp6Z
 myGA==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796132189; x=1796736989; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=nA8EZaIioNY1KORuoJyFeU6qPDZDA+itpeK0D6rehb4=;
 b=kLrt8rAs1KuloHM1Fy54/r7axDZM+fIwz3MmRoqS87TDydx4SNZfkbWEQY1stGdV26
 lCzPySEhJO2RGJaJEz2VmwHxBlF3vY6QAqSLdbPMG8cSclHACiEoUV1C48hRXjMhD6Nl
 Lear/Mj3mMO+NqV+9GMVIjtj04gb/78AC8M6DnZWFLsILB5SeuSQSrwgvIrpCzOxm62q
 7fmk/C1LxREJL7EIJGRA478i73Iq49k3DBuHUkd8ZYOVTiI3WjndL1MfAxXnKKjzSj0G
 qZJwBSwX9mN7dMV2HSsdt8Tnfh5I3ZoxHsyN2xmA5cOL3RvkD0PZYMn8oHDokoM3u+Le
 UEIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796132189; x=1796736989;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=nA8EZaIioNY1KORuoJyFeU6qPDZDA+itpeK0D6rehb4=;
 b=tpyS9nBQldv8kwraHLE0QC5J1UA5FEH0EbCk825qrxnVs75cNvlWvV6SBDrFkffHAP
 TgM+8VCOk+tfYdteTyfvuNMt+P9HGuG0Ar9lOEVQU2RDtpcFU/pJU2Slv5AczpIun894
 vz5pJj2lrPGENDh0+9M8mdcxDt3Niw9b78M8ywCOrpp29Yw0YS+7JLqrR1dQ3IDB6tfu
 MjuOHlvpoNDvGmkex6d6u8tEqXoitr+szbAnodlI8oSpem5fJ863vhUxEC6sdKMJXLDZ
 8oByH+dqgLpKQo0q4zHLoQI0Nwxd5fpq86sMpx3yR76j7EbfUtbt3LZnPnR3XHVQcCY1
 TDWA==
X-Gm-Message-State: APuU4Z8kCrC2IdQUF+87hLt6EavmCf7rnMFV7s+MmJ/UU8YOpIizOlqQ
 yYa/LULmT6CBSueqxv70XFP78yLsEAi34kLwrU0uPBsChupkYvbrCk2OZXNSOhoyiLUhoh9El+L
 3JKqU12DE9hTdSdcUri0IG3Q1M9UX0ec=
X-Gm-Gg: AZFdTZdQt/M68qw2x04kK6Jb9mPgAxFrZHVRIP7c1d4Zi3z4c7Yw1+DPm/KI5n0Z4vr
 TH/SG+cRrbP44gTk26CDc9KK+rViNRJbPkQauY7x4AGPHaXBWhEv0UT3u96JGnIB6CspTIcmgX4
 h7V/c0YAz4A66ia87Q7Crh4jYObey8TEPXEG3hW8c4IaSEvCb09jUBbwFAQ9d0ZhWAQZDcudXFk
 g6FDAfZI4KjQhlHc7TqGsfHzG9a6F+tegcJz/pXUILQcwqV/y2xS5q7lZQXwlK/gDxMQdT5Nk3M
 KwA4BBMBnSqj8xuj1HjfQXHCZFKd3xa62IZ/tQgxRMA8uWBVv45CY6NpJR+QHC7E1knYFhcXOuH
 EscRAACtE4Kcljj/B3CYuz65OgnfzW6RDrR9ZFm0HpgzwtZYkASeSeJZaNcMcbA5WQNpS
X-Received: by 2002:a05:690e:12cb:b0:67d:a8d3:ec67 with SMTP id
 956f58d0204a3-67df4467315mr16204157d50.86.1796132188625; Tue, 01 Dec 2026
 05:36:28 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261130-ide-resettable-v1-0-b4601db78a8d@gmail.com>
 <20261130-ide-resettable-v1-8-b4601db78a8d@gmail.com>
In-Reply-To: <20261130-ide-resettable-v1-8-b4601db78a8d@gmail.com>
From: Bin Meng <bmeng.cn@gmail.com>
Date: Tue, 1 Dec 2026 21:36:18 +0800
X-Gm-Features: Aa3M54rNffLjcpoLpL7jfAKJsG-KWRz1n0WhQo-cDZWyy3VeBpIlI6te2njYdpE
Message-ID: <CAEUhbmXBq7AQ5a7sSKObkmnTrciGFS5+0_39cza1_93J-vbUKA@mail.gmail.com>
Subject: Re: [PATCH 8/9] hw/ide/sii3112: Convert to Resettable interface
To: =?UTF-8?Q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Cc: qemu-devel@nongnu.org, John Snow <jsnow@redhat.com>, 
 "Denis V. Lunev" <den@openvz.org>, qemu-block@nongnu.org,
 BALATON Zoltan <balaton@eik.bme.hu>, qemu-ppc@nongnu.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::1131;
 envelope-from=bmeng.cn@gmail.com; helo=mail-yw1-x1131.google.com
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
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 1, 2026 at 1:41=E2=80=AFAM Oscar Alejandro S=C3=A1nchez Lucero
<aleszlucero@gmail.com> wrote:
>
> Replace the transitional device_class_set_legacy_reset() wrapper with
> the ResettableClass interface by implementing the hold phase in
> sii3112_reset_hold().
>
> Signed-off-by: Oscar Alejandro S=C3=A1nchez Lucero <aleszlucero@gmail.com=
>
> ---
>  hw/ide/sii3112.c | 6 +++---
>  1 file changed, 3 insertions(+), 3 deletions(-)
>

Reviewed-by: Bin Meng <bin.meng@processmission.com>

