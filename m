Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03F3C606A680
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 18:52:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v2BylOyS
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYpR7-00059w-Gv; Wed, 02 Dec 2026 13:52:13 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYpR5-00059O-VN
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 13:52:11 -0500
Received: from mail-ej1-x62b.google.com ([2a00:1450:4864:20::62b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYpR4-0003xO-24
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 13:52:11 -0500
Received: by mail-ej1-x62b.google.com with SMTP id
 a640c23a62f3a-c4203bbb1e9so2291180466b.3
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 10:52:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796237527; cv=none;
 d=google.com; s=arc-20260327;
 b=H1ez7K1ihWFYgVDqi/Np7b3+dl7Gq/TgmCb0R1Sxdq8tLsuyA2LGKchpx5D0kQOH8V
 /YxkP/sbmdDaiIlGu+YHjGrTVGTeyhBMBRGxhXhaXi99+jTn/ZcBXogVZM6UC1RdONk3
 PZxH+Y0k1mGcYsWhBwym0VYebgvJzFPFnNgW05XhGg22EYhUsNEuRTG+HdnGvoReSp8p
 GFwugNtB0RFt5ADR+we/6I0Uj3rqxjHuxwTn8uOF8pdj8KMeh8KTNikh1NblIIJeFuI9
 GxJiK4WVVa12AzDt4TwbcrwJ9HbNQica8+iUo6KgPduZ57kdwNYkQFHCK299k/n8In7F
 +zMQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=hDUyTEWiHTnONrl6hEiYJOXxQCc5JM7peYB8Z62KRyQ=;
 fh=qmRn6f+787lJk7neugMecgjc2H/n9ACaQUQCEz5HUKI=;
 b=LyWshMPtLnH3ownYTqVO66Zt7JCA+kMjNLMdf+inLV/VJuU6nLeZmW+QRKyra69Vyi
 gBtP8noW4nmM3cxE9RCdjU64n5VKndsWTZjNwZBydmiaek7Otk+9eDMbH+E77296PheV
 9Ef8p9ttwMQTZxfPJFsb4yXn5hg68oAIsAEv1PlseUnB1BnGGh8KQdWOC0MTsa/cOirw
 kCFYpBxSe6jrHon3HPgwuPT6U1vedxPQE6ItOAKtAOs6Oetd1xGtL2NL/DUBFUxuhLA2
 kE63E0NsQEs9tOs5LxImFgkt2z6BpgV4/dzJmpwM7bg2tqXkFgLLnzb+/XLzdzrS/0Em
 5Crw==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796237527; x=1796842327; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=hDUyTEWiHTnONrl6hEiYJOXxQCc5JM7peYB8Z62KRyQ=;
 b=v2BylOySQzMKIO0KTDD+Vxs8XY20S9diwTEDQb+8qWpfZLzQglRaW4yR1vOhbStetq
 qH/t0LLCHjf8tdlEpf+Y55D2N5okv27gGkRYHGabUP1yN/pEgjTv84BDn+Tv5zgFrZ3V
 M130BG3w6DXAdqwJSBGXxd2NJJTUhomHouIHczyUq4sJcLhhiAs+AKjZLOhf5BBTDZAX
 snSGPg6ciXU95YPHXUwIeRYaGFBZwyYKpuckfyThhLuoNEzd1691FxBEhxWc95T5DPNA
 Hz41Da8CpdKQFog5Ab+18VMpTeO0B4x5jHYnnOoxW3aLEENjtgHjP6mFeRd+4GZmDYpT
 OVDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796237527; x=1796842327;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=hDUyTEWiHTnONrl6hEiYJOXxQCc5JM7peYB8Z62KRyQ=;
 b=qD3HNAwB02B/MHj/7McLySikJppz4HENwUKvudPrwgrCX9Ce1F1gFpJ52o9pO70e8R
 khTbKj41pRCVDPZ69zZDAeZMm50W3rrskm7c4Op9/6GZpRzPiqvEJb59nA5k3MXM48dH
 zxpK6S7MO+JgikHod7Qi9rC6whbGVcXQN+Tg++TNfGfjGTMh4FW5P5xTw6CZp5UYDkUq
 lTORUJ0yefK/2QBnLwKO9O1VuS77vTQcUcbvmu6l9rXyaGFKIU5+/8eAgP9CbgB448Ed
 +ohceG3q6d/gbbdgccBACP0zrSywGzwUX3YDvbAyQzEkeB+701QwAu4QNmv3pAcnOqA7
 vtXQ==
X-Gm-Message-State: APuU4Z9F6m40NUdgCyzWU68FA7BP9EM3tfRZDGWwzv0TzqqzFZX5JfsM
 9yWkUpKunvHaGw90v5aWxZSlRHq6qTqlkn0poU+jUVjbEW8BIKiUpiG6JLALipsc0AvU+KseNZT
 qsUUL5Xi7ge4S0YyOuhxq91DZBuyKPOQ=
X-Gm-Gg: AZFdTZdoubV9Mti+D5zH7z+2TwYaEMICaLJcSGClyJ1B3o/gMAS7Dui+9QqJAdNRyqy
 qs0UGZ0/DgyWoMd2NnwXb5ofDKjfikWLyltxgK/mk64Kk/BgRJus3t3fOxL2PvPy7V1LLC6Q0lG
 ACh+96hj7WEDYbKq4XhCCOd9yU9kRyrkUIqon9sCXsYMfrKNEKqO9VbhTtj5Xbyr+6IIG9nr/jF
 dg/aRP8jQcwj82t8IiXWlH7l6YRc3KvBZbkuxK8fYHjwF7ekw5EUUtKNe++310G9IfUc/fSobzW
 29SLNjxA9gGIfI3TePaxd0SWc8dSdPS43vPjCC+dRvtlJL4BnAUIv6JYxCZdppBmaEGYvf+Bp+h
 LTDKUwCl+ymi60fI2MDNnLIK2eASIHmwA4ADtCPn/SGk1HnNS1g2xBin6ZyHDciGNad8KqoUMMR
 iPlWLN7mYEz5OfUw+fv08QuZNj/DS0sr0=
X-Received: by 2002:a17:906:ad8d:b0:c50:5e10:71aa with SMTP id
 a640c23a62f3a-c513a5e212fmr2950199266b.14.1796237527076; Wed, 02 Dec 2026
 10:52:07 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261130-b4-tpm-resettable-v1-0-8222931a1f92@gmail.com>
 <1c92d1c2-b5cc-4bcf-848d-d1f4c2f870be@linux.ibm.com>
In-Reply-To: <1c92d1c2-b5cc-4bcf-848d-d1f4c2f870be@linux.ibm.com>
From: Alejandro Lucero <aleszlucero@gmail.com>
Date: Wed, 2 Dec 2026 12:51:52 -0600
X-Gm-Features: Aa3M54qz-l4_yIOoDTn9f6mf9qrOoDF0LbpaQ9Rk7Qs8v0a8hHR8DNhbjleokhs
Message-ID: <CAHDi9toqGk-hXtwPkSssWVSLBi7AyJiEROOv=LxfwRVBeJS2oQ@mail.gmail.com>
Subject: Re: [PATCH 0/3] hw/tpm: Convert TPM TIS devices to Resettable
 interface
To: Stefan Berger <stefanb@linux.ibm.com>
Cc: qemu-devel@nongnu.org, Stefan Berger <stefanb@linux.vnet.ibm.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2a00:1450:4864:20::62b;
 envelope-from=aleszlucero@gmail.com; helo=mail-ej1-x62b.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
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
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Stefan,

Yes, the legacy reset mechanism invokes the callback unconditionally
regardless of the ResetType.

In hw/core/qdev.c, device_class_set_legacy_reset() sets rc->phases.hold
to do_legacy_reset(), which simply calls dc->legacy_reset(DEVICE(obj))
without inspecting the ResetType argument. As noted in its comment,
legacy reset has identical semantics to the three-phase "hold" method,
so RESET_TYPE_WAKEUP already triggered a full reset before this change.

Implementing phases.hold directly therefore preserves the exact existing
behavior without any functional changes.

Best regards,
Oscar


El mi=C3=A9, 2 dic 2026 a la(s) 8:58=E2=80=AFa.m., Stefan Berger
(stefanb@linux.ibm.com) escribi=C3=B3:
>
>
>
> On 11/30/26 5:59 AM, Oscar Alejandro S=C3=A1nchez Lucero wrote:
> > This series converts the remaining TPM TIS devices in hw/tpm/ from the
> > deprecated device_class_set_legacy_reset() interface to the Resettable
> > interface (implementing the hold phase).
> >
> > All three devices call tpm_tis_reset() during reset, which lowers the I=
RQ
> > line via qemu_irq_lower(), so the hold phase is used in accordance with
> > docs/devel/reset.rst.
>
> Do you know whether the legacy reset also invoked a reset on
> RESET_TYPE_WAKEUP? That's really the only case where I am not sure
> whether we should clear all registers.
>
> >
> > Signed-off-by: Oscar Alejandro S=C3=A1nchez Lucero <aleszlucero@gmail.c=
om>
> > ---
> > Oscar Alejandro S=C3=A1nchez Lucero (3):
> >        hw/tpm/tpm_tis_i2c: Convert to Resettable interface
> >        hw/tpm/tpm_tis_isa: Convert to Resettable interface
> >        hw/tpm/tpm_tis_sysbus: Convert to Resettable interface
> >
> >   hw/tpm/tpm_tis_i2c.c    | 9 +++++----
> >   hw/tpm/tpm_tis_isa.c    | 9 +++++----
> >   hw/tpm/tpm_tis_sysbus.c | 9 +++++----
> >   3 files changed, 15 insertions(+), 12 deletions(-)
> > ---
> > base-commit: 9751c62358073580cbf330a4df22077a7c6a407c
> > change-id: 20261130-b4-tpm-resettable-dd282d31c475
> >
> > Best regards,
> > --
> > Oscar Alejandro S=C3=A1nchez Lucero <aleszlucero@gmail.com>
>

