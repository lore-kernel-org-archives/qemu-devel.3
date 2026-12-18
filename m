Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACC74606A32D
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 12:54:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=b3/cPguW
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeXTJ-00023d-LQ; Fri, 18 Dec 2026 07:54:05 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xeXTI-00022d-FI
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 07:54:04 -0500
Received: from mail-yw1-x112c.google.com ([2607:f8b0:4864:20::112c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xeXTG-0002Qq-TK
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 07:54:04 -0500
Received: by mail-yw1-x112c.google.com with SMTP id
 00721157ae682-8b6fc6923f7so15790267b3.3
 for <qemu-devel@nongnu.org>; Fri, 18 Dec 2026 04:54:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797598441; cv=none;
 d=google.com; s=arc-20260327;
 b=c/CgA1nkB6YxTZnJ0vTrVft/KCfb8vvDH2w3JR/7HD2eOlLWd5nid+qt5A3k0+iM4k
 jSbOYlyQxKA72DPtPnrs3csJKgp3LTqRoJAm7VlM90tSUlDMckbHUcuI2vQilN8rKGVF
 lhQ1hYu0BvrZHE10JbwqNE/i9xY9t5kqIG9Z/gLRwu1x6RI2mKVASCO1F8zB+EyR+oti
 wmJIaKvOHAWiXMDGP5TMWP10sNLhRfFMnkm2vo2WhnCYStKDHe+97IFZedSY2mBPARTa
 HO/pdiSi1NsVtrPzG11XYVl7ddpjFal4om5DrczllaBYtLPCXEMhmiNVuuTef5DfOhqx
 raPw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=IjjBBwscu1+yrar+Du/VioeQS0uFceg2QqQpWfGjeVI=;
 fh=pW3w+0O79snuYzG6fGEjEJaWl6HLUqKxiLVxOQgwfn8=;
 b=ipBVx3o/nCuzWl//5TJBwkg9efemnYqeQod62cNbE5kfCUv4dS2Uxv6+ULvlCJ4iQn
 Faq/p3hU7UFbfMT2HFi3LX/k9GpvDeJPQ+bHTOV9CtUhboFLpqJSaRTrjSVD+WBe0dOI
 RippctCr9OCA35nt4oGEqdwZBGJGxjEBaFaxz4OSQM0BSJNZAVLqLNLajn8Yg7HdqPjM
 p7tKlkdJEob2JzvLZ+Xo4ESoOWaGg2mGqYJCY3SNKKuybuymJrw7b7fzJMFlQJOPe7ij
 js33gKuf9b2zG7sspmDdeiqw3j0R9iNh+zoo/USRGQz9n1UVDvkMj3hA5rRCvkxQhQUm
 HORQ==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797598441; x=1798203241; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=IjjBBwscu1+yrar+Du/VioeQS0uFceg2QqQpWfGjeVI=;
 b=b3/cPguWGiGa3RtShZv7ThN1Nn0NGYPAnctLrHPqRgqxMNgHjMRaye8YfQWkdlWDDF
 oON6AUg8OlP++6dR1zFTii+lm09nffjdNZ/8Z7MNR1OvPu5msL63Q03EJfftoM2osljS
 8tFhbr/n3szl5+CfekSRQZprG7UtL0O17wjj+rFTlHKNwTLW3vXx2oSj6kI756Wknr9g
 6zMQMQFgbgRKG8P5f9caOH3xVMGY1HZNmhX4QmvKt88a3ge0Ccethy3BoDufDJxp8ZMJ
 Al+Qoc9r+s5Vz/9J7AmDEVIwqwshVyxw8MYXdcredCC1rwZRJeRvDhYjx9TryzghCfYf
 mirw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797598441; x=1798203241;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=IjjBBwscu1+yrar+Du/VioeQS0uFceg2QqQpWfGjeVI=;
 b=1UA3OZsHCKPdxtGQfLhLbBayXY6UPiBMZZHn1vM6RX+qlZsUepgsvMRyDuDDmxDjVe
 awmd+FbMwzOR8PKMcliKgHJTHh13oHUCkC+at2FaM9i0Vw+kBL/xsK5NlcbeAofPFuMJ
 xyWn60H5SuarfFaSx0NyX49cwH4oaEDkWYTDxgE63ccvAkd/gAQhTtgUiPOkFfnNz/lB
 9cxikmxbj0l5q0feVr138a7o6xxOWEUwqQQTERCDWdoFn0+X+x1rqCgK5UNsd7/MJAAs
 tZcGC/14bk7XxZIARLN8POs8M70RsYmCVkZFcVyidwMVIad+jPRWQsuBbfLBobiT054y
 tR6g==
X-Gm-Message-State: AB4q+uH7Ge4wcwKLlYh6f+CjmFZgZOUyYFjmoVf456jjxGElYOai0HoF
 ju/BKvmmCqxH8KmO+Vb8Z/aJ0cRTNtq3zj5a2OJLj+l0v5v1IV+cimuGd8OPxQEt3mOZulzj5Xs
 5SuYdb/aarobHtLlDcY20fAHttgZtrYWIfQRwHkXyUw==
X-Gm-Gg: AZFdTZeLo089mCzOCR3LYV1dnyxoUR6+qlTAyglGDIEKiUzfxU50AeiGASU2oTKy7sl
 DZJmzsTzT8py9+gw8JJZjpr9DKi6IBk5l2rFXCyvC/MiMcOObhNTtFC3m8U1OIiDIcax0ZGc1Bz
 saGV3gOQlO1zwwlxczzetV1gZAIA7QG61Rj/IDv67UMDLfolmvtRzT/pWnHg9OLRJtcQEtvheeg
 piGdGwDsKmQRti7X1QbhX6lwdT31RATEfPFQ7g8lHKU7i12FQ3FaYg9OPhiZtrLc/F3UYO5PedT
 0cTqhRuC9txQ/gkHOYjgFVDp1OKm0hTEca/VToDgLMOhCjsTTRUxrfckw7n9dW6/m4jC0D0/lMp
 nWAQ6aI4kH6ORFw3PjJfYHWmQEcVGziehDqTjAFDRKzwove2qgrMn4Oq6StUv/5NxBYjkN3HGyz
 yy0VcTfhlDykhVeR4/Yj72ka14eyZywdGkwmJi4FxhJw==
X-Received: by 2002:a05:690e:4808:b0:67c:1fc:2a49 with SMTP id
 956f58d0204a3-680bd5ab944mr1486989d50.54.1797598441379; Fri, 18 Dec 2026
 04:54:01 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261218111704.1516266-1-berrange@redhat.com>
 <20261218111704.1516266-8-berrange@redhat.com>
 <CAFEAcA_uU3vc6q8m=pdKXLLbG5xVdd6gMW2kf7kNXR9p=miSoA@mail.gmail.com>
 <ayUnuK70tc8eLZGi@redhat.com>
In-Reply-To: <ayUnuK70tc8eLZGi@redhat.com>
From: Peter Maydell <peter.maydell@linaro.org>
Date: Fri, 18 Dec 2026 12:53:49 +0000
X-Gm-Features: Aa3M54opM1UEAjiNHn3400VwGiKz7zAGT5u_LOSCIO5CYEs7F7GUidemD-qbMiw
Message-ID: <CAFEAcA-kHgscgy6QsSrvT+-mZPQEcJcarV-75Dvk6iEmQbx8dg@mail.gmail.com>
Subject: Re: [PATCH 07/27] rust: declare hpet and pl011 devices as secure
To: =?UTF-8?Q?Daniel_P=2E_Berrang=C3=A9?= <berrange@redhat.com>
Cc: qemu-devel@nongnu.org, Paolo Bonzini <pbonzini@redhat.com>, 
 Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::112c;
 envelope-from=peter.maydell@linaro.org; helo=mail-yw1-x112c.google.com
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 18 Dec 2026 at 12:32, Daniel P. Berrang=C3=A9 <berrange@redhat.com>=
 wrote:
>
> On Fri, Dec 18, 2026 at 12:03:42PM +0000, Peter Maydell wrote:
> > On Fri, 18 Dec 2026 at 11:18, Daniel P. Berrang=C3=A9 <berrange@redhat.=
com> wrote:
> > >
> > > If enabling rust, the C impls of hpet and pl011 are replaced
> > > by the rust impls. For secure machines, qom-test passes
> > > "-compat insecure-input=3Dcrash".
> > >
> > > Since the arm secure 'virt' machine uses pl011 and the pc/q35
> > > machines use hpet, qom-test will crash if rust is enabled and
> > > the hpet/pl011 are not declared secure.
> > >
> > > Signed-off-by: Daniel P. Berrang=C3=A9 <berrange@redhat.com>
> >
> > Are we doing this only to prevent qom-test from spuriously
> > failing, or are we doing it because we want to provide the
> > CVE/security-policy guarantees also for these Rust devices and
> > by extension the still-nominally-experimental Rust QEMU support?
> >
> > I'm in favour of the latter, but I think the commit message here
> > could be clearer about what the intent is.
>
> The immediate need was simply that the qom-test fails in
> CI because Rust is enabled, and these devices are used
> by machine types that are required to be secure. I guess
> I could turn off the security checking in qom-test when
> Rust is enabled, until we flip the switch to make Rust
> the default

I think that having the Rust impls pass insecure=3Dinput=3Dreject
and so on is a good idea even before we make Rust the default.
In the unlikely event that we get a pile of security bug
reports about the Rust implementations as a result then we
can (a) fix them before we make Rust default rather than
afterwards and (b) have better information about the
maturity status of the Rust code to make our decision.

-- PMM

