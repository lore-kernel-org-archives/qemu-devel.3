Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32F81606A322
	for <qemu-devel@archiver.kernel.org>; Fri,  4 Dec 2026 15:33:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=IyVLOtPi;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=P8b6DVl7
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZVHX-0001Xd-3U; Fri, 04 Dec 2026 10:33:07 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <thuth@redhat.com>) id 1xZVHU-0001Wz-Mx
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 10:33:04 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <thuth@redhat.com>) id 1xZVHT-0000Tj-7D
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 10:33:04 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796398382;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
 bh=rH+xPA0TFAet/ltpS5DcvveiiBwZPwSMUmavqVi4z0M=;
 b=IyVLOtPiDeWdTbPUuKFhNMUZrknK1H26KYhk2u7qjnqFI9/OS0+E8x5YTZ+Ris2HRhjTm2
 Wk2Q3OS4/xOxI14DlPhgtPhzIRLDxp7b2Xr7TuQ4p3Z41xFFjy0QCvqcMRPvZhktBfljga
 Av4rACixrp+ZkCPzA9+rExzlJJZVVgs=
Received: from mail-wr1-f72.google.com (mail-wr1-f72.google.com
 [209.85.221.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-587-KZAJJVt8PrG-jUK2dNlVxg-1; Fri, 4 Dec 2026 15:33:00 +0000
X-MC-Unique: KZAJJVt8PrG-jUK2dNlVxg-1
X-Mimecast-MFC-AGG-ID: KZAJJVt8PrG-jUK2dNlVxg_1796398379
Received: by mail-wr1-f72.google.com with SMTP id
 ffacd0b85a97d-48e1d839ddaso752808f8f.3
 for <qemu-devel@nongnu.org>; Fri, 04 Dec 2026 07:32:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1796398379; x=1797003179; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=rH+xPA0TFAet/ltpS5DcvveiiBwZPwSMUmavqVi4z0M=;
 b=P8b6DVl7cugCzDxYTwF2GLvHMWT3plMdgdg2ZY/5BYPwYCkXU5DAAFjgbKg8gjzGrn
 tRTUkRlWWdv3nVQ5oaqYb+ooaRwvUC6GXcVAAOKrbJ39eDGcFiQ03Q7T6oE15/xYeRsv
 D+yqzhkXvqkSpzUOf7o07PssISrQCrVYJngyGDmHRJ6RvuACm9BXVK3/8R/KFrexaqt3
 svy/ExmQFRUheq6pUeZ1IzsR+roEbbHWi4YLh/Vi7HR2qQc55b3qAK6/1vj+c8B84QH4
 XH2Vj/S5xRQBJtSOOVLPCHFJEb+ctx2zNu/YT/JTXAnQw6b7sEbC4EGSKrRcn9MN0oCB
 30Gw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796398379; x=1797003179;
 h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=rH+xPA0TFAet/ltpS5DcvveiiBwZPwSMUmavqVi4z0M=;
 b=FYAc+LZ3mIZfBo6N2H1keQY4+HKabDlx9xLLqtl/M+FFVY5EwZ1aracYBIlOOyo4S5
 M1Uh1VYyvGYYjqf+r2pJXurG1CxzRK00WZ2pdONTjmXRWiDm4LuO+VEQRxj+1Vt118TI
 oW3vDA5Pm6+PyD1G4o8O36VtzkhZU9jCsa0OePGvkYIFQLdS+fxguCpGXivqLdeUanaN
 Et93o7aTKu1jH4e//s/5mORl/mUa7EipOvC6VjFKVYpEMvYOI6sHg3NXp8OAbuW9yV34
 fkTnLmU0Q31btq6HcYn1nTOP9jmsAznF1qas3A7+9VivPM8fE9rbnowFo+ud3T3PSONR
 YINw==
X-Forwarded-Encrypted: i=1;
 AL+hErGrd4kacaCfq+K9ulPNWkSR+ext9vaI52pc+T2bYBePBJtPkuK+Vb1ODm9qhttRpNWg2JHTAfCqSP10@nongnu.org
X-Gm-Message-State: APuU4Z/+TbpbRiLRTX0AeiFgYjD/WaCnY6XPQd5+JW/uYpZfBCdk5JnM
 yaCNgHw1yL8Y4gvqFIuJH8WvbAwP4hTTkCPQCFUt2Sm0czlzSRoUNTJkvh7ZtRZ46Wfkyu3Q1om
 Qc/1a36xgxdp27/skUyD25kHlucBWz3AfSAI84atXE0EGhwEuOcIJXJwa
X-Gm-Gg: AZFdTZcW15YexP3xpzrkOV07me3JG6MI7utxny5BIDcbd0as4CepeKfd6FRQOi20A0l
 PrfEqzjq5aPRhGh85+oaSW7CzI6Y7qtATlRYWCWZ6HRc2pThHnija+K8/ZIbX6iFbEKjQHyXcXg
 hfnO4v8uT/DR/NZlj9c11hlk6QFJ7kPMyafJFn0rcb+AeHnjUI5kxNmDJlcddW6FJsOI/PKDCbw
 8lS8MiLEDXD/t9gcTRttAME/ANGHeU40Br3rwHTSOZ+dirfO5ZXSCJ9YhETm4db6JbwNs6H1cVC
 TfXhg9dXSYGmqAWZ49rD+cxM9x3OeJyxnnNYySWEaTzRo6H5OihBf+7VwXJrPqJgHtnMqooFAen
 wj3KG64fUHzDHCqtJJN8uOA6MhngPA0HU2DpKTrUwT44=
X-Received: by 2002:a05:600c:46d1:b0:4bb:69f2:87f7 with SMTP id
 5b1f17b1804b1-4bbeb8b07ddmr42615825e9.18.1796398378944; 
 Fri, 04 Dec 2026 07:32:58 -0800 (PST)
X-Received: by 2002:a05:600c:46d1:b0:4bb:69f2:87f7 with SMTP id
 5b1f17b1804b1-4bbeb8b07ddmr42615385e9.18.1796398378512; 
 Fri, 04 Dec 2026 07:32:58 -0800 (PST)
Received: from [192.168.0.9] ([47.64.113.95]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbea2a0484sm60985915e9.11.2026.12.04.07.32.57
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 04 Dec 2026 07:32:57 -0800 (PST)
Message-ID: <aee58a6e-1dbc-4265-9697-8248f062a598@redhat.com>
Date: Fri, 4 Dec 2026 16:32:56 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/6] util/qemu-timer: Support reentrancy guard and use in
 pcnet, hcd-xhci
To: Peter Maydell <peter.maydell@linaro.org>, qemu-devel@nongnu.org
Cc: Jason Wang <jasowangio@gmail.com>, Stefan Hajnoczi <stefanha@redhat.com>, 
 Fam Zheng <fam@euphon.net>,
 Manos Pitsidianakis <manos.pitsidianakis@linaro.org>,
 =?UTF-8?Q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>,
 Samuel Thibault <samuel.thibault@ens-lyon.org>,
 Paolo Bonzini <pbonzini@redhat.com>, qemu-rust@nongnu.org
References: <20261204131946.2175006-1-peter.maydell@linaro.org>
Content-Language: en-US
From: Thomas Huth <thuth@redhat.com>
Autocrypt: addr=thuth@redhat.com; keydata=
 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
In-Reply-To: <20261204131946.2175006-1-peter.maydell@linaro.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=170.10.129.124; envelope-from=thuth@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -28
X-Spam_score: -2.9
X-Spam_bar: --
X-Spam_report: (-2.9 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.142,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-Spam-Status: No, score=-7.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Am 04.12.26 um 14:19 schrieb Peter Maydell:
> It's common for devices that use QEMU timers to do things in their
> timer callbacks that may either directly be a DMA operation, or to
> call out to other device models (e.g.  by setting an interrupt) that
> might indirectly trigger a DMA operation.  If the guest can arrange
> for that DMA operation to be to an address which is in the device's
> own memory-mapped registers, the device code will be re-entered in a
> way it doesn't expect.
> 
> Our mechanism for avoiding that is the MemReentrancyGuard.  We
> automatically set that when calling into a device's memory operation
> read and write functions, and if the device directly uses the QEMUBH
> API they can ask for the BH callbacks to be guarded (via e.g.
> aio_bh_new_guarded() or qemu_bh_new_guarded()), but for a timer
> callback the device has to manually enable its guard.  We did that
> for the USB XHCI device in commit f91b0544fe1f ("hw/usb/hcd-xhci: Set
> reentrancy guard in timer functions").
> 
> To make it less awkward for devices to enable a reentrancy guard for
> their timer callbacks, add support for the guard to the QEMU timer
> API, in the same way that we did for the BH API in commit 9c86c97f12
> ("async: Add an optional reentrancy guard to the BH API").
> 
> This patchset updates the timer API, reworks the hcd-xhci fix to use
> it instead of manually enabling the guard, and uses the new API to fix
> a bug in the pcnet device. (This isn't a security issue as that device
> is outside the security umbrella.)
> 
> There are a lot of timer_new* and timer_init* variants; I have only
> added versions that let you set the guard for the specific case that I
> needed for this device, rather than adding a lot of new wrapper
> functions with no callers. We can add others as we need them.

Thanks a lot for tackling this! Patch series looks good (apart from some 
minor nits), and I also think this is the right way to go forward with these 
timer-reentrancy bugs!

> Side question that I thought of while doing this: should the code that
> enables a reentrancy guard take a QOM reference on the device while it
> holds the guard? This timer code, like the AIO code, imposes an
> implicit requirement that the AIO BH or timer callback doesn't
> actually free the device (since it holds a pointer to the
> MemReentrancyGuard across the callback call).  That seems reasonable,
> but maybe holding a ref would be more bulletproof?
I'd say, let's start small, just with what is done in this patch series. If 
we later get bug reports that we can fix with additional QOM references, we 
still can add it easily on top since we now have everything properly wrapper 
in the timer API.

  Thomas


