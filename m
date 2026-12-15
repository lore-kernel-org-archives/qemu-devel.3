Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F519606A329
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 13:28:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=xqSFqzac
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdSZu-0001F7-Bf; Tue, 15 Dec 2026 08:28:26 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xdSZq-0001EI-He
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 08:28:22 -0500
Received: from mail-yx1-xb12d.google.com ([2607:f8b0:4864:20::b12d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xdSZo-00082e-He
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 08:28:22 -0500
Received: by mail-yx1-xb12d.google.com with SMTP id
 956f58d0204a3-68081eb31cfso776191d50.0
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 05:28:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797341299; cv=none;
 d=google.com; s=arc-20260327;
 b=NdrPX2LQlggSdVRM7Ch8vkSD5ESkOPr10pfHlUWqP8mE0BRQ6eXhL4XJVYZ2jschv0
 JDPiL+nBuhghFej32usFRk1XumLT3r1FQshT5a+QcibGDOsv10inUXI6YFKLxEwwk/ub
 sicxAfdgzk+wHOfk8SL0ITseERyijkspE32/Mjui7y8bB8Y+RgaCp8NoQahEIolZ8MsE
 QCT5IeJnfhOgB4hk9H3Jz9++2/LQU96FlrvvE5OdZbaS1rfNfhyY54nmfE9Qr9xTepM1
 0ZxkeCCoV94Wm940qP5IyB4lAlzRwHuhu81QwLqF1FCutP/GaYX8oNif+79B3ptr4TmO
 9QcA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=Sf/nQ2Bu7HuJaIvY+ytf1qbXW0tfe03LMSuBAASgmpE=;
 fh=KE3T6s4H0ChpMKYI/h/x13iZi63AQA1EnpHUoBSZsrc=;
 b=R9HMjCBLCODxX3HJ8eRdM9sl+jGrO26/6Cpqf6NBSbVZ4MfjuHG32moJH9Wchi3Bmg
 dDq6nMzkbCby+Vk65oNwWbu8xsUf3+BJyCEAzU1B6CvH2fWTpjoQ16WZMLwgQxvBG4bo
 sA69OrUinXrlnUPypBSsv9azyT/NLJcGr6rk2Sn+NN0oLT6srppipzTOLCOolClNjW3V
 vst8Jku2vCKm5eQr/YgGj/FcKKF0+MY37G3dmowBLmrY3H1e02NT7RhdrS1p/7gi1xqz
 QidFZfIhcGFNzUKERqUCXZgltLquTD0nkw6b4w2vO5BQIamKtzjNKEoar58KutiUqYaO
 oFZA==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797341299; x=1797946099; darn=nongnu.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=Sf/nQ2Bu7HuJaIvY+ytf1qbXW0tfe03LMSuBAASgmpE=;
 b=xqSFqzacEBuFcGjaG065JORwB8q3LaG3kL8U83oj0KqkFSEDPm72XyurluQrXxUw0u
 pmmxgvs486Fnisf4xsq3q4MYg1mNNHlU5nHQTKjVBD2x8+jH0VKkjiNywSodYyhr6VHj
 ZLZueZasGVnXcr+Rs3V6jqMhHv2S75/aatVlXBoFx5aegO48MMR9wIMX3b+byZ9Mtpc5
 ZQEW0kRUNnnqI5yPfYOzwiFbgM4wuzFA10CpVM2L3rtHk7n920+2kPu142hOoCwFl4/h
 1TT1vwM0UXhftbY/qxZYxA1bIIcBPCydGu8tzQSzQDI02dzWBWCzPqjluTeQwjRGryVP
 PxOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797341299; x=1797946099;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=Sf/nQ2Bu7HuJaIvY+ytf1qbXW0tfe03LMSuBAASgmpE=;
 b=U6x13ain2HLXRqiego0Ong6/ivXwj19RnNXLfUmgoYMyXmNuDii278munS7hCiVJzw
 qeVbXWnbKW87zqOwobPDQDJEiBdAtAcSsLMSAUDT6Q1fQ/WADMHG3bZi/JraLM8h6f7C
 k3O8DrqKMqJdQ/u1QkTcc/r+WqgVHDtEx39iDdWEwD1dv4tqUHmh184EiwywSNpxm4zH
 kTHv4H0G5qHY9Yj/UbQMEQIQogho8jvkvTdVvGSRwvbUya6tcx9E9+JvLpsy4PckOws6
 fktuLPGqotHB2ALdx/ZxaxWHfdEWw+qT/0pIYwlpZ5Oo5PcaKytAKaPWmdMP/kG5wXBk
 tPhw==
X-Gm-Message-State: AB4q+uGh9ysWsZxP6Dci8JfFlq7it9Jw69fvghD3tiZoCbmhz9pVe7rh
 yyAqmlSs+yD80CQbiYbezhJb/cFHb7LUlhvrg11mk/rrIiNRqmHxNH+12krSq7FrS4dB+hxSxu0
 VtqidhlL0IJ1OchVsiFiVkvNdxJIsln/k/lXvaBPL0w==
X-Gm-Gg: AZFdTZe0n0EN7/xUzn0S/dn4XV7erhTXxgb1uUFi1bkWgfVZ26YOGKKgbYwfc4Cfr0B
 NYI0HviTYnhWs8tdDu4u9yaNV3xtbJMGxIKNxusEEUYgaBrZUqMOmUtlruFBl43oES3pGOIwjC4
 qJELrkOzgOk8TztaBdwLLMxI/uV1T+emOAv91JLgzgO7Cb0IWuIV/ysMmBzw3GjyGWHPbwkpGHs
 PFdgXlSBm2Ww6RHsK2ca3EQ36WLMbzzkp4o0hMZcBgWQ42VwhbC7qmk4CtT6uF6trxeC+ZzALVg
 PIiycrGDgKQIf5JsVH4tatujNyfktY5Z4NewqyCETH6rDHGa1+xtw2NvkaUtHcWhpDNo1U7uRQ8
 oTt4YZ2IpVGiYJ5+Wm296jQxRh23q6UpssCSBG6ylohAbXMG65CCuzYAssFS5lryYSxKRkP06C2
 799ud3PXq4KvAVxmgscnvY0VV3UMd7+rzuVS2cMuiaqEUeZCD5TqMRV06kZQY8u90=
X-Received: by 2002:a05:690e:d58:b0:67d:f3b7:4af1 with SMTP id
 956f58d0204a3-68067e8ab6cmr2066519d50.87.1797341299031; Tue, 15 Dec 2026
 05:28:19 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261215131141.45430-1-mohamed.mediouni@linaro.org>
 <20261215131141.45430-2-mohamed.mediouni@linaro.org>
 <CAFEAcA9LrQ=Whxv9Y-iQUvG=fv8jo=WSC_XCER02p8a06FZTTA@mail.gmail.com>
In-Reply-To: <CAFEAcA9LrQ=Whxv9Y-iQUvG=fv8jo=WSC_XCER02p8a06FZTTA@mail.gmail.com>
From: Peter Maydell <peter.maydell@linaro.org>
Date: Tue, 15 Dec 2026 13:28:07 +0000
X-Gm-Features: Aa3M54ppMsqSsVir8jdgR0kEslo1fLJkG7HFLwS8dgy9masfhkOufQexwNO60yY
Message-ID: <CAFEAcA-NdP_tej9M6u-rT1GrWTrvcPe89qDF_nSGmuNh2NEmeA@mail.gmail.com>
Subject: Re: [PATCH 1/8] chardev: qemu_chr_write_buffer: return 0 on EAGAIN
To: Mohamed Mediouni <mohamed.mediouni@linaro.org>
Cc: qemu-devel@nongnu.org,
 =?UTF-8?B?TWFyYy1BbmRyw6kgTHVyZWF1?= <marcandre.lureau@redhat.com>, 
 Paolo Bonzini <pbonzini@redhat.com>, qemu-arm@nongnu.org
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=2607:f8b0:4864:20::b12d;
 envelope-from=peter.maydell@linaro.org; helo=mail-yx1-xb12d.google.com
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

On Tue, 15 Dec 2026 at 13:24, Peter Maydell <peter.maydell@linaro.org> wrote:
>
> On Tue, 15 Dec 2026 at 13:11, Mohamed Mediouni
> <mohamed.mediouni@linaro.org> wrote:
> >
> > In the specific case of an EAGAIN, 0 bytes are written but
> > that's a transient expected state instead of a failure.
> >
> > So in that case, return 0 as the count of bytes written.
> >
> > Signed-off-by: Mohamed Mediouni <mohamed.mediouni@linaro.org>

> > +/*
> > + * qemu_chr_write_buffer
> > + *
> > + * @s: char device
> > + * @buf: Buffer to be read
> > + * @len: length of @buf
> > + * @offset: Offset
> > + * @write_all: Retry until the write is complete.
> > + *
> > + * This function returns a negative number in case
> > + * of an error, or the number of bytes written otherwise.
> > + *
> > + * EAGAIN isn't considered as an error, but as a write
> > + * of 0 bytes.
> > + */
> >  static int qemu_chr_write_buffer(Chardev *s,
> >                                   const uint8_t *buf, int len,
> >                                   int *offset, bool write_all)
>
> The return value from this function is passed through as the
> return value from qemu_chr_fe_write(). Some callers of that
> assume that the EAGAIN case will be a return value < 0, not 0,
> for instance in char-hub.c:
>
>         r = qemu_chr_fe_write(&d->backends[i].fe, buf, len);
>         if (r < 0) {
>             if (errno == EAGAIN) {
>                 /* Set index and expect to be called soon on watch wake up */
>                 d->be_eagain_ind = i;
>             }
>             return r;
>         }
>
> I suspect you need to fix up the callsites to handle both
> "returns 0" and "returns -1 with errno EAGAIN" first.

See also this thread from an earlier spin of Phil's patches:

https://lore.kernel.org/qemu-devel/CAFEAcA_kEndvNtw4EHySXWwQPoGs029yAzZGGBcV=zGHaj7KUQ@mail.gmail.com/

-- PMM

