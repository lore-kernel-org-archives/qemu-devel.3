Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15C14606A31D
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 12:48:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=zB7zFDsu
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdoQp-0003Or-KE; Wed, 16 Dec 2026 07:48:31 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xdoQo-0003Oc-By
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 07:48:30 -0500
Received: from mail-yx1-xb12a.google.com ([2607:f8b0:4864:20::b12a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xdoQm-0002En-CP
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 07:48:29 -0500
Received: by mail-yx1-xb12a.google.com with SMTP id
 956f58d0204a3-67921b515a7so2020897d50.2
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 04:48:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797425307; cv=none;
 d=google.com; s=arc-20260327;
 b=oE3qXIf363gPXlfs+4f2Cg2djpZrR58wZI+fVIhUDkEH2A5GYkmnl85mzl8u8WEEiE
 8MhieLjoSWiSWJYp8ifz45vUkjWwzIYul8bF9Frqd/5JBVE6seCi7CBzWFcUTmIKJ2QY
 a37c+S/8z9jsJDIHBHMU7eCsqVMDNcgVuGZkaCE1eQLIpIInwhDvEaLBNxJVxX4TGuUd
 Si080d0ndp4HMrT7J44IHXRDnnOgF8NajI8qo8k4XiJnYSweF6duZnvn9gqZWWSLoYQy
 Y/hf+yXdDcKVrGvHKJwgtn8wxWksTXNJiq8kcFuoCkgdPkn+6MfREaluNTXd77hDdJv1
 xBHw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=4hP918+hr/9BgjA0yyjeiwlz4oQxdbA3N8hxtuxKRKM=;
 fh=4Hr+BRYBqhshnpYTFZvaFRmGqGK46YHoLHzvpILwm1g=;
 b=Fdrw/zfN/5zmd56d8adk0ys0z9i1O83xSSObZTOshzIVNmaAtZTOMMCzUTutzfTvhs
 bCokWsT24Rx2MCeL1NYBX5LmSXPiKa5SfCWB7lri0sKSfFjVXMas1yXL96uhT1TMZlhO
 CH6WBzjH0T1i2zv3Mgy7EbPtEJuVsjF61WPGlAqH2PsRQa3lu91sQ/ljJr58gaT+55xJ
 6RCNa6AxXPTXf30Fkqewm8A10GdXlTSOGMezpfWdXyN6sIbR31t3QqKM96G7dAsdKEHl
 tKvfYPj1QPvsC6HjOM9wRXanSzdcolBE1p393oQNhRQKJ9qInDzpHJvlO/LbS/i6G5/d
 KWHQ==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797425307; x=1798030107; darn=nongnu.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=4hP918+hr/9BgjA0yyjeiwlz4oQxdbA3N8hxtuxKRKM=;
 b=zB7zFDsuT+e+iig/e8/rQOwbO/3kmZdEGdkUBhTbU2A8AVMZrzAqZ7kS3cjZxNJbd3
 2QjiYjjZgdMBV8f3lc2LAouG4c4LJ0uVhYWH4Zj3APQz07CClM2NP3kg8yZsY8Q7dW9n
 EcQiTz7wuELeQ9srlV8an3ilOFvVj3ANuVd+N/aO8KG6iYumf+rgkDYI4qx7X4XvB104
 KrslrahAvUnVoF+xoYqS7oXDlGKyteiJajxwEBBgzlxuAtFSYq3ehkdwkgq51U0ewUs7
 skDLozOKuRviKPlPZev/bEwFPBmWGg+xz7oHiZ1B3zvGhzImAyR66hdzeLKMOcn0h8ua
 40FA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797425307; x=1798030107;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=4hP918+hr/9BgjA0yyjeiwlz4oQxdbA3N8hxtuxKRKM=;
 b=RZYY42cis1mt/qgrw/pmxNGSWccKvzsjspUlWgx4xf/2f+qFx4yhpz2m0qXyuVOiFq
 IZzGw0yAvhJfj1pR5NVSc4goBZ/QVKNcoQp6/1/UCTTep/dItAViP0TB82Jl5fetMwza
 DTWb+5KX+LZUVD6pzpwMLrdIwTcQ8ptP3kXfuGxJwwG4ADPh0ANfjyfIT7+iOWw/c8tU
 ptnDVODNUfNQ4+09+E/Ju77iolkraTe7TBVO9yYwgcoAsn7DGgCTAyWUuFusX8ZorrPT
 7wCb2oeNqs1xWTZu6gKT4HunHSZ010PS5bWX08PYvPTzYUD3B0gtfjrPaYYyAtFZ/9Vp
 JF5g==
X-Gm-Message-State: AB4q+uGBn5rovpoA7U6EHaNPhNPJtEsbhGQrpkhU2CLOkWfpbQ/IZb1U
 TVv/ploeWLINrTfjfHmiNHqIhepJN8l/2hvhM6RueSyKio1qb8GBBarRs9u/cC5ACkhRJtHiazz
 V4UvpzO2PIx9N/+NOxKO9p40zeVbIDp7JWrndWkg7T14tvNdcJVdSY8c=
X-Gm-Gg: AZFdTZcp/63uMPcolROPoedVpUaZgb/PINpq8MrOTzvuuCpOwEr7MihPNfRQ8bz4Q/R
 FmFSQh/ezUUS8fngkS0f2WGlC7WanCeU5CyLgXTwGOJBgHdqwgbGAlxcrQiHjES3R2Blq3CRcQC
 8nWRyWm2NPNLsHUoAnmc1RpiY4kEDAAxO6nuSRZExuko4hAoXmyp9nc17ShkNrnnFqguJ/3gUnY
 uMgrSX4M8advJUCxSUqp53BldJLc6zNx0cs5dzLkqYUMoJF3E0hZ7rYlCPH6UR/TYN4eBg+3t6B
 f5Qo00G9VpKroi/y3qXwX/WKBcWbGJ3WJTEWzCx9jiMnJ5/cSEHf2PGPZRqUf/JLpJNxshPUaQO
 SZ/ulVAaXnJV1mfZJbLWoaVkshjeNwq8Q+9YyoXqjlCK4ib4dRTb7qwxnp4BgpQfy5Ug82/ZBfn
 dhreNOyzVa6sabyuJ3lMvDEbDvFxmUSXE/k9At4hY9dg==
X-Received: by 2002:a05:690e:458a:10b0:67e:ca9a:1fa4 with SMTP id
 956f58d0204a3-680a5ab7acdmr675169d50.91.1797425306424; Wed, 16 Dec 2026
 04:48:26 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261215190627.3850482-1-peter.maydell@linaro.org>
 <20261215190627.3850482-14-peter.maydell@linaro.org>
 <8656c6ed-bf15-432c-b8ec-bdcb521ddd60@redhat.com>
In-Reply-To: <8656c6ed-bf15-432c-b8ec-bdcb521ddd60@redhat.com>
From: Peter Maydell <peter.maydell@linaro.org>
Date: Wed, 16 Dec 2026 12:48:15 +0000
X-Gm-Features: Aa3M54olT_udn0R7k0s-cAsOD_tJV5MVD2cx6ooWjAgTdBSoaRZkE24fqvSX_cQ
Message-ID: <CAFEAcA-n9Xh2w6DKiDgKo3cpEadSOWThUv_Sy2=X3K6MThR-Ug@mail.gmail.com>
Subject: Re: [PATCH 13/15] hw/pci/pci_bridge: Implement
 pci_bridge_engaged_in_io()
To: Thomas Huth <thuth@redhat.com>
Cc: qemu-devel@nongnu.org, qemu-stable@nongnu.org, 
 Paolo Bonzini <pbonzini@redhat.com>, Stefan Hajnoczi <stefanha@redhat.com>, 
 =?UTF-8?Q?Daniel_P=2E_Berrang=C3=A9?= <berrange@redhat.com>, 
 "Michael S. Tsirkin" <mst@redhat.com>, Peter Xu <peterx@redhat.com>, 
 =?UTF-8?Q?Philippe_Mathieu=2DDaud=C3=A9?= <philmd@oss.qualcomm.com>, 
 =?UTF-8?B?TWFyYy1BbmRyw6kgTHVyZWF1?= <marcandre.lureau@redhat.com>
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=2607:f8b0:4864:20::b12a;
 envelope-from=peter.maydell@linaro.org; helo=mail-yx1-xb12a.google.com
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
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 16 Dec 2026 at 09:53, Thomas Huth <thuth@redhat.com> wrote:
> Am 15.12.26 um 20:06 schrieb Peter Maydell:
> >
> > +/**
> > + * pci_bridge_engaged_in_io - check if any device under this bridge is doing IO
> > + * @d: the PCI bridge to check
> > + *
> > + * Returns true if any device downstream of this bus has its
> > + * MemReentrancyGuard engaged, meaning that it is currently inside
> > + * e.g. one of its MMIO read or write functions. If true, this will be
> > + * logged via warn_report_once().
> > + *
> > + * This should be used before calling functions like pci_bridge_write_config()
> > + * or pcie_cap_slot_write_config(). If it returns true then the guest is
> > + * trying to get some device on this bridge to do DMA to its own control
> > + * registers. That is not possible on real PCI hardware, but it can happen on
> > + * QEMU due to deficiencies in how we model the PCI address space. We mustn't
> > + * allow the device to be re-entered via e.g. its reset method or hot-unplugged
> > + * while it is in the middle of DMA, so the caller of this function should
> > + * abandon processing the write attempt.
> > + */

> > +bool pci_bridge_engaged_in_io(PCIDevice *d)
> > +{
> > +    PCIBridge *s = PCI_BRIDGE(d);
> > +    g_autofree char *name = NULL;
> > +
> > +    if (!qbus_engaged_in_io(BUS(pci_bridge_get_sec_bus(s)))) {
> > +        return false;
> > +    }
> > +
> > +    name = qdev_get_human_name(DEVICE(d));
> > +    warn_report_once("Blocked reentrant IO to PCI bridge %s control registers",
>
> I'd maybe say "Detected" instead of "Blocked", since the blocking does not
> take place here yet?

The API docs say that all the callers are supposed to abandon processing
of the write attempt, so from the user's perspective I think "blocked"
is accurate. I wanted to avoid having to have every caller do its own
logging by putting the warning here.

-- PMM

