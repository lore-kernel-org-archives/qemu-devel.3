Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30A28606A32D
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 10:21:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ncDUa04r
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYKzN-0005VJ-Tb; Tue, 01 Dec 2026 05:21:33 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xYKzL-0005Uw-T3
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 05:21:31 -0500
Received: from mail-yx1-xb12b.google.com ([2607:f8b0:4864:20::b12b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xYKzI-0001Rd-21
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 05:21:30 -0500
Received: by mail-yx1-xb12b.google.com with SMTP id
 956f58d0204a3-67db6d4054eso12888551d50.1
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 02:21:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796120486; cv=none;
 d=google.com; s=arc-20260327;
 b=a/cT3oX9jt3YOj7Q+f8qDt+8W2lZh52VgUbOzoKHe/7GQGZtW75Qgm4TM/rba++9Sf
 LoqVdNz+xfVkU/FIMJiFSEPXo/xW3o2j105ww3J+YIT0QvNuWBleJ/ZvPngfBp2JoZhg
 3vFaVpPSPqIg/hXiEsTYNkzUn8mgBvVGF6ecSO7JV8kGhnsyQM5m4wWCv79AZmy4jVG6
 03VNZtZMaV0VCODzqFeIUZLhbrC6tZav3kT4yelTABFxvmTCUt+ugjBeKJdA7h5INv76
 ddd/o54msc2unzzh6t9m81uuRrEhXXxXYhvDzD3D/crxQhYIkssYUq59Q/Rb7RhIZ/HW
 Fgfg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=Naglb/PEGoGBdT0DjM0gt7yvXwBeysB2KNRnI35tobY=;
 fh=2DoM2832NpVV1JUDmJGuH+EAfrv/45rrvwJU5bqR20w=;
 b=hlPoKTnslmDRQ1i1ueh9PVjoVsFhDw0Y9cA3HSwISOSXGWVf1LGDQqmtNCmKL6Izb8
 VqzDXhGsexHUBz9yFJ0DGsz/RcMni1vcgvcLK1rXEjEc3YLyw5jXUQGzy/vPK7+iLnkJ
 c1sTBCIhlVj2REfRM5hYFU/S1fFbdFI4ZWT4bOBS5xJ7MCVyUb+UOhHa4MiMMFGzDxIm
 CHb1ywdbIMKhd+st8gjcnjs2453mz+N9B2lKVDxhf0mktxIEVUpCAKMkmrSUY2hVBlZS
 ebVJ1RY2KEuZsabBXSE3K0cet7uefG9oMiKRCEc3/+v74ejZfspt+Og06MaHa6pIkxAi
 iIVg==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796120486; x=1796725286; darn=nongnu.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=Naglb/PEGoGBdT0DjM0gt7yvXwBeysB2KNRnI35tobY=;
 b=ncDUa04rWXVceLy7/atSAXG9lGb1MTFDRYD355+sY7t2odia4x7y02uUZ/fkB20kbp
 1UEqNDfg7pyldNmOHS6Q7HwSnXYMdzP+yAIqlBkldb7RvGbd79e6WeJeMGsUfuqer56g
 LSzNHM/7gEgYgRKf92MXw9CMCi1RV2t7HgdX7zLSJKmiaILmseUMj5VWCUdwQturcKzS
 sgEfX7aWOmS6NBZl7HmAafqFh/vuzEZ/zGq1xzD3jOFqExkbpKUopWYPB+8BPBgjhOKI
 t2qu9x/HT23EJRO1z9ZgiuLddiQS2yG6yRmFT1Gplm9uFPPqOwJlKzKpk2t15IoUh63n
 oCww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796120486; x=1796725286;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=Naglb/PEGoGBdT0DjM0gt7yvXwBeysB2KNRnI35tobY=;
 b=dlu9CzOWD0fw6gdx7e27J/sxK6ATmjuJo2LMSQXzxboIQb5uwot5kb66rFq9UjKcO2
 6szifBkEAiewgmfgJqPPhWCAxX5r2vUptFpsy5LSL+MwKNE5WkPU9T3Aoh1df7mEJ5y9
 1qtldxvnqdOHBP+YmG/7p7aJM1IUELe4aM9EhXbxHjUT3/CXf1QLzg2EFAQ9AqrQs/j8
 vFM5ZWdQ4mvAsXHX+mqPz3x2gj/MJU9v08zHB4TwGx8hyoWLbg1jzxg0xw/X8E8CPkcY
 f1DDnhsxN9SIf0u2wdBLovu5uQ9BtQdyi8M2GtsITfjIiVVq9rJdx5WwWTeethglyvs6
 TaSg==
X-Gm-Message-State: APuU4Z80oaBEbxuz8yS/EkaWp1jaCJY1/lC6iSZJEv0BI33Z1JVzaXon
 T9rAWZg1oS/dvJfKXw61PYOwjvtfcUgWCX1jrlzUWsBUx9DgWi+FueXASH+BKsQnXghDkVfdVhJ
 ufxJAmQoIkRaEpxq3jPqf1vADVULudyegapS/Nneo+w==
X-Gm-Gg: AZFdTZcfMgXpA3YFhW6zOwDlrnPMROU1wwxFFuj8hfz3blFKAP5nsubcI8Lt7BL1zyp
 QEw6ZLGMSf8FlgQFZpHTvmHUAIac3UBt5qtU4vTPK/GEzF650wb277l/bCR/5v9TXvrJNNe5/Za
 Lbhb1LaUbmN5pW2ZJLAbkmZI6FzW8frtpyYDrjCG99/erOPMO5pSc4m93NMJWXKr15yuPVXDQqG
 0sh0sqZG58UmbPk0qGrs9KmTEa0JW+KPFRiXMqKXEU8kguzJwDiyLwe75DzsSiosTqS/rcBtAdW
 Rla+kPVoDIkz9P21OguZxItXBnx3G7X7spoG0pj3YonmOIM3bBc8u+MmJiZMH5fy61bDyLEj9mQ
 PaOKImh/shPYjifDfFG8kNz2QfF/GuMR/6X+FjU2TOpbrg0wApRiAQ+9mq4NEqt/OSnstzQGsZ0
 tUL5TFZ8ZsEgU0pQsImiCM
X-Received: by 2002:a05:690e:484d:b0:67d:ea8d:e437 with SMTP id
 956f58d0204a3-67df4442fe0mr9987429d50.73.1796120486430; Tue, 01 Dec 2026
 02:21:26 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261130-4729-out-of-bounds-rx-interrupt-idx-v5-1-f6dd76686e8d@gmail.com>
In-Reply-To: <20261130-4729-out-of-bounds-rx-interrupt-idx-v5-1-f6dd76686e8d@gmail.com>
From: Peter Maydell <peter.maydell@linaro.org>
Date: Tue, 1 Dec 2026 10:21:14 +0000
X-Gm-Features: Aa3M54rT9niCSZiBOlUli0rC90IlGWh5Z1xFAGLcoEmWJhcoQaj7A3cFIxLAJaU
Message-ID: <CAFEAcA-g9n41-XKPEQefbsWA0yawC0mRnsZkVOKE-+4usskWog@mail.gmail.com>
Subject: Re: [PATCH v5] hw/net: at least one TX queue and RX queue
To: Andrew Nguyen <xmphyr@gmail.com>
Cc: qemu-devel@nongnu.org, Dmitry Fleytman <dmitry.fleytman@gmail.com>, 
 Jason Wang <jasowangio@gmail.com>, Karl Mehltretter <kmehltretter@gmail.com>, 
 =?UTF-8?Q?Philippe_Mathieu=2DDaud=C3=A9?= <philmd@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=2607:f8b0:4864:20::b12b;
 envelope-from=peter.maydell@linaro.org; helo=mail-yx1-xb12b.google.com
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
X-Spam-Status: No, score=-20.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 1 Dec 2026 at 05:40, Andrew Nguyen <xmphyr@gmail.com> wrote:
>
> Previously, there was no check for a minimum number of queues when
> validating a VMXNET3 configuration. Therefore, a migration state with
> zero RX queues and zero TX queues would be valid, meaning there are no
> interrupt indices to validate.
>
> This change will require at least one RX queue and one TX queue. Although
> there's no public specification for the minimum, zero queues just doesn't
> make sense. Guest software doesn't tend to program zero queues and other
> parts of vmxnet3.c implicitly assume a non-zero number of queues (e.g.,
> vmxnet3_indicate_packet():1052).
>
> Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/4729
> Reported-by: Karl Mehltretter <kmehltretter@gmail.com>
>
> Signed-off-by: Andrew Nguyen <xmphyr@gmail.com>
>
> Reviewed-by: Peter Maydell <peter.maydell@linaro.org>
> ---
> This is a resolution for issue #4729:
> https://gitlab.com/qemu-project/qemu/-/work_items/4729. The issue is that
> a VMXNET3 configuration with 0 RX queues is loaded. When one of these RX
> queues is accessed anyway, say, rxq_descr[0], it could have an invalid
> interrupt index that was never validated in the first place.
>
> Signed-off-by: Andrew Nguyen <xmphyr@gmail.com>
> ---
> Changes in v5:
> - Check that the number of queues is not 0
> - Ensure that the VMXNET3 device is active before throwing an error
> - Link to v4: https://lore.kernel.org/qemu-devel/20261128-4729-out-of-bounds-rx-interrupt-idx-v4-1-039f71402977@gmail.com
>
> Changes in v4:
> - Edited commit message to be more meaningful
> - Link to v3: https://lore.kernel.org/qemu-devel/20261125-4729-out-of-bounds-rx-interrupt-idx-v3-1-18d377f43be0@gmail.com
>
> Changes in v3:
> - Deleted the v1 commit
> - Link to v2: https://lore.kernel.org/qemu-devel/20261124-4729-out-of-bounds-rx-interrupt-idx-v2-0-cd18eec4f369@gmail.com/
>
> Changes in v2:
> - vmxnet3.c: undid v1
> - vmxnet3.c: when validating the queues, not interrupt indexes, check for minimum of one
> - Link to v1: https://lore.kernel.org/qemu-devel/20261115-4729-out-of-bounds-rx-interrupt-idx-v1-1-164891765f6c@gmail.com
>
> Changes in v1:
> - vmxnet3.c: changed the RX queue interrupt index validation for loop to a do-while loop
> ---
>  hw/net/vmxnet3.c | 11 +++++++----
>  1 file changed, 7 insertions(+), 4 deletions(-)
>
> diff --git a/hw/net/vmxnet3.c b/hw/net/vmxnet3.c
> index 24c551a054..5e3e7efccd 100644
> --- a/hw/net/vmxnet3.c
> +++ b/hw/net/vmxnet3.c
> @@ -1382,17 +1382,20 @@ static bool vmxnet3_validate_queues(VMXNET3State *s)
>  {
>      /*
>      * txq_num and rxq_num are total number of queues
> -    * configured by guest. These numbers must not
> -    * exceed corresponding maximal values.
> +    * configured by guest. These numbers must be at
> +    * least one and not exceed corresponding maximal
> +    * values.
>      */
>
> -    if (s->txq_num > VMXNET3_DEVICE_MAX_TX_QUEUES) {
> +    if ((s->device_active && !s->txq_num) ||
> +        s->txq_num > VMXNET3_DEVICE_MAX_TX_QUEUES) {
>          qemu_log_mask(LOG_GUEST_ERROR, "vmxnet3: Bad TX queues number: %d\n",
>                        s->txq_num);
>          return false;
>      }
>
> -    if (s->rxq_num > VMXNET3_DEVICE_MAX_RX_QUEUES) {
> +    if ((s->device_active && !s->rxq_num) ||
> +        s->rxq_num > VMXNET3_DEVICE_MAX_RX_QUEUES) {
>          qemu_log_mask(LOG_GUEST_ERROR, "vmxnet3: Bad RX queues number: %d\n",
>                        s->rxq_num);
>          return false;
>

This isn't what we want, because vmxnet3_validate_queues() is
called from vmxnet3_activate_device(), and there device_active
is false (we haven't activated it yet) but we do want to fail
if the number of queues is 0, because that's the "guest
programmed a silly thing, reject it" case.

Maybe what post_load should do is:

   if (s->device_active) {
       if (!vmxnet3_validate_queues(s)) {
           return -1;
       }
       if (!vmxnet3_validate_interrupts(s)) {
           return -1;
       }
   } else {
       /*
        * Device inactive: ignore incoming state that we won't use
        * and will overwrite if the guest makes the device active
        */
       s->txq_num = 0;
       s->rxq_num = 0;
       s->event_int_idx = 0;
    }

(with validate_queues being as per v4).

Unrelated issue: should vmxnet3_set_link_status() really set
events and trigger an interrupt even if the device has not
been activated ?

thanks
-- PMM

