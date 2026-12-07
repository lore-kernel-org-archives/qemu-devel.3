Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E3CE606A31D
	for <qemu-devel@archiver.kernel.org>; Mon,  7 Dec 2026 11:39:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dQaplvmC
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xaX3q-0005Le-DT; Mon, 07 Dec 2026 06:39:14 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xaX3p-0005LG-Ab
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 06:39:13 -0500
Received: from mail-yw1-x112b.google.com ([2607:f8b0:4864:20::112b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xaX3n-0003x5-Js
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 06:39:13 -0500
Received: by mail-yw1-x112b.google.com with SMTP id
 00721157ae682-8b5981c4834so27962647b3.2
 for <qemu-devel@nongnu.org>; Mon, 07 Dec 2026 03:39:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796643550; cv=none;
 d=google.com; s=arc-20260327;
 b=DjGy38TEPl45kY5yl33kXTC35b0OPIx7SCQWi7nSjfO6NSr7uueKiGbjg8Dh+c0K5C
 Jrh0CM7U1QmFrJ1BsDg6SBot2yo7LNnhgv+lyXY+EYSoiSEyOkjXqf9oH7YfEaqF5UVn
 szroTxUkrzo82q3G2Gj5P6bfvOz2YxQ5LVJEdYZVHAdIZ0da768s9mTVqeA+jyUejfSX
 yCHIBtTweWc/I1dtBI7OaPvk98ixnxVGHr6Dnjw87XrfvI0RPcRlbHQAaK+cMxwP3dIM
 724h+2kKywdMzFPVesEMfnkSv3UHgFwLc7bOYW97TP8isJY7PK2/14OtoFZRtp855XCM
 RW3Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=53EtetQI0AXU/RB1CrhjHJS6bqfRT9+OEI3xcWBUWRU=;
 fh=Xsw1mqvCXB1ATkTS/aPAPRyKon1l7nsQxRiAI7jzpNo=;
 b=MoEa/TA6S8RX5ETrCy5Gm5GON37OXk+OUUofKQxVXtSPN7V7UivxBPVyxcxlgGlEUg
 +97A1hp2uK9Ybv5GL98xy1wrUDgGaf9g+S2gjfQNSTuKtXosLJaQCmtdKeY/O9P6KSr2
 LnfOkL6T4FGTPT8Pskxhr9sG1/D8L1Q31fk6OX6U4d/oW9D6qcqBjXpSKzehJRTX7fcu
 odKP8TZCsehvJCMGPHp+xOppjyb30kqeIuRtxnk2iXs4CHNYov1pULdvk28FgpPcFo6P
 A2o52Vk7DQyCRwUitb23JS/vhBDrwqiprDpRPoEmrfF4WMyFqLDTzA/deWY+CbWMLBis
 XqLw==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796643550; x=1797248350; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=53EtetQI0AXU/RB1CrhjHJS6bqfRT9+OEI3xcWBUWRU=;
 b=dQaplvmCe4/U/61r6NhKHfO/rgJo7Cvz0tFRGPpplH6K7LX6RWxLefNt6TLwyPJyIp
 MxgeBk7eZKaIyM280yKYeNf6eLC5f3cbIiAvaJwp7FP9F406pP2i4hbZfVEIh+lgyec1
 p82QtyfgKJsUw/Ruamau8Y2HZ1GaGF+SbnY4DRw0p42rHKaMZxh5nQ5IWXR1ZrmPZbGT
 Pcu7zeY2MEIsgmmDtGNodvurMEjsFIIue6ucxRUUF5h+zzb+CM9pYSaKUM1vRISlfyfG
 MDdvwy9CFHpwlWy0eBthqIDCn93NL3CAygBT+//zOYlcCtZ7R6qs+OPUb2iwrWobf/vf
 sxOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796643550; x=1797248350;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=53EtetQI0AXU/RB1CrhjHJS6bqfRT9+OEI3xcWBUWRU=;
 b=aE+mbA0YuKx4Y4CpOz5CrO0jUCYmoBKFdf6kVYp5Qbb1PKV5buOSgUc/RCbZmlVyuo
 isptMzVQXI5+2+pwYq3IkyOA6Vn9EBxalprG/s9cebE0abeaWbGsDfgM2RvO+fxiBJSW
 nYt+AIwRVdIKyj7ad1WwOd+NM6cktY88q0zHXSEBQLzHxvREwilTg4dqRvyHZikdOD0Z
 Y/JZdrmzg1KuH93LCzZAZ2lQDyXybcZPQ7025r15LF/H4uWuM/fjDt4jWz4vQfXbl54a
 RR6HpcJ/WkepnPEViD+ROAcX/c1f9x9BEtdWAh8kLn/XAu6HPLLEiJVtmPuFE9I652SF
 S8GQ==
X-Forwarded-Encrypted: i=1;
 AL+hErEuW8y+bKUssTFdA7k/SrQBqCvV18vKUNDRraVCEoUm1w6P0L1F0hsWFvYJGC08DzsxLsfey8mXoMR3@nongnu.org
X-Gm-Message-State: AB4q+uEsQgYSu4T2so/cqjw1N+O2xzmvOz6y87o3LRueXUqCJKjJqWX/
 iT7kcyGHwD57M8T/+6gL0cwg3xZHMulci+d+4Z3iiFsHMVj1Rlj041iH0n8pcSFm4gUADIMic4v
 uf9QQZxbmwlWlxZDfy4FBSY5n8e2NbSs=
X-Gm-Gg: AZFdTZdDcHTVvM0yrcblvzmp6beNAGGwXsRSm5DPunHKaRfDO2QMp1oSb3ViyLBIq0s
 g6bjqpsHJT8wARD5A7N3edaU10jrBls2vNTXFHsDSzLsiUxhqXJPukMtS4mB9nRVMn7sXrBe1jt
 G0N2Q6szNfR7Y/xcoQVPhNDqoPndwxNTB08JiCInP2nQy8x5LB3qIsQfQSxIdtHfZ5PDRGug+2O
 KUncBluHmi78CcEeZPo9dtHEiiUwNCqE5ymPy7HsKZlpOK3TULW3epmgojmy5XGdpEf70SMCBba
 nRNS07UUd7QytF14vwBM+KEh/JOm63CJVyl+Vhd77pLohi2sNHwiiODaL2fy1ZSihIoRJ82bNKt
 bqIuOW2C1mssj0c02pmE6Z7fWuUkHdjq5hQH57Yl7i273IqFmC3g4gCyCcRcR34Rs9ng=
X-Received: by 2002:a05:690c:6611:b0:8b4:ecc0:2fd with SMTP id
 00721157ae682-8b660d4bb52mr42565907b3.31.1796643549982; Mon, 07 Dec 2026
 03:39:09 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <cover.1794558546.git.w-yf22@mails.tsinghua.edu.cn>
 <2b14e487c5719cb70f78515304293990c0abdccd.1794558546.git.w-yf22@mails.tsinghua.edu.cn>
 <c3b6b057d1ee4b070c36e43b46573749722dccd7.camel@alistair23.me>
 <ea03ee71-2c32-4184-837a-6e0fe3549c06@oss.qualcomm.com>
In-Reply-To: <ea03ee71-2c32-4184-837a-6e0fe3549c06@oss.qualcomm.com>
From: Bin Meng <bmeng.cn@gmail.com>
Date: Mon, 7 Dec 2026 19:38:33 +0800
X-Gm-Features: Aa3M54qVDNilBYTWvlCrhEfpA7mNo2M-U2ErkfYCn2A9KqqYYwmpxR0yh5g2LXc
Message-ID: <CAEUhbmUgYTW_27iAhh4uJetmJq7eOOwhmPmWwPnNHH_E2nKU9g@mail.gmail.com>
Subject: Re: [PATCH 1/4] hw/block/m25p80: fix erase past the end of the flash
 device
To: =?UTF-8?Q?Philippe_Mathieu=2DDaud=C3=A9?= <philmd@oss.qualcomm.com>
Cc: Alistair <alistair@alistair23.me>,
 Yifan Wang <w-yf22@mails.tsinghua.edu.cn>, 
 qemu-devel@nongnu.org, qemu-block@nongnu.org, qemu-arm@nongnu.org, 
 kwolf@redhat.com, hreitz@redhat.com, clg@kaod.org, peter.maydell@linaro.org, 
 jamin_lin@aspeedtech.com, kane_chen@aspeedtech.com, farosas@suse.de, 
 lvivier@redhat.com, pbonzini@redhat.com, bin.meng@processmission.com, 
 tangtao1634@phytium.com.cn, Chao Liu <chao.liu@processmission.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::112b;
 envelope-from=bmeng.cn@gmail.com; helo=mail-yw1-x112b.google.com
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
X-Spam-Status: No, score=-18.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 7, 2026 at 6:54=E2=80=AFPM Philippe Mathieu-Daud=C3=A9
<philmd@oss.qualcomm.com> wrote:
>
> On 7/12/26 06:51, Alistair wrote:
> > On Fri, 2026-11-13 at 17:41 +0800, Yifan Wang wrote:
> >> From: Chao Liu <chao.liu@processmission.com>
> >>
> >> Erase commands are addressed at the containing erase unit; the flash
> >> ignores the low address bits, so an erase in the last erase unit of
> >> the
> >> device must not extend past the end of the backing store.
> >>
> >> Fixes: 82a2499011a7 ("m25p80: Initial implementation of SPI flash
> >> device")
> >> Signed-off-by: Chao Liu <chao.liu@processmission.com>
> >> Signed-off-by: Yifan Wang <w-yf22@mails.tsinghua.edu.cn>
> >
> > I think this fixes:
> > https://gitlab.com/qemu-project/qemu/-/work_items/4049
> >
> >> ---
> >>   hw/block/m25p80.c | 13 +++++++++++++
> >>   1 file changed, 13 insertions(+)
> >>
> >> diff --git a/hw/block/m25p80.c b/hw/block/m25p80.c
> >> index baf798c6b5..2a882c392c 100644
> >> --- a/hw/block/m25p80.c
> >> +++ b/hw/block/m25p80.c
> >> @@ -639,6 +639,19 @@ static void flash_erase(Flash *s, int offset,
> >> FlashCMD cmd)
> >>           abort();
> >>       }
> >>
> >> +    /*
> >> +     * The flash ignores the low address bits of erase commands and
> >> erases
> >> +     * the containing erase unit. Reject requests whose erase unit
> >> is not
> >> +     * entirely within the device.
> >> +     */
> >> +    offset &=3D ~(len - 1);
> >> +    if (offset + len > s->size) {
> >> +        qemu_log_mask(LOG_GUEST_ERROR,
> >> +                      "M25P80: erase at 0x%x for %u bytes is outside
> >> the "
> >> +                      "device (size 0x%x)\n", offset, len, s->size);
> >> +        return;
> >> +    }
> >
> > This isn't the right approach though, see:
> >
> > https://lists.gnu.org/archive/html/qemu-block/2026-07/msg00293.html
>
> Likely now fixed by
> https://lore.kernel.org/qemu-devel/20261205163305.1623319-10-bin.meng@pro=
cessmission.com/
>

Yes, the gitlab issue should be fixed now by the patch above.

Regards,
Bin

