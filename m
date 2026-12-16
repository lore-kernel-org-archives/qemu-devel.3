Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0005606A32E
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 07:54:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Pv8zzUeu;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=guXG00FY
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdjps-0001AG-93; Wed, 16 Dec 2026 02:54:05 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <thuth@redhat.com>) id 1xdjpm-00018u-Ou
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 02:53:58 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <thuth@redhat.com>) id 1xdjpk-0002oQ-Vh
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 02:53:58 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797407634;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
 bh=YY+oQnNaxYwgGRQQspQOYvEP48BpYePP3DO34b+wUh8=;
 b=Pv8zzUeuPBkkE7jKiLWJykvsf1twsTZsFDmi1S4flIpODEvY1XRvdGYNqykW5DODOODKJE
 Lc9S6rGtHLKN8VOXfEzfFdzGAE3/eRW4ugXdaqj/2dD2WQUt2Gwhe9KytCbps4S0bbnFYz
 NwbRfF2iCqkfx49nPZw5d1g1Lxn/8Sk=
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com
 [209.85.128.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-511-irr8Lx6PP5uaULUDoh3pjA-1; Wed, 16 Dec 2026 07:53:53 +0000
X-MC-Unique: irr8Lx6PP5uaULUDoh3pjA-1
X-Mimecast-MFC-AGG-ID: irr8Lx6PP5uaULUDoh3pjA_1797407632
Received: by mail-wm1-f70.google.com with SMTP id
 5b1f17b1804b1-4bc2a904758so14369405e9.2
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 23:53:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1797407632; x=1798012432; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=YY+oQnNaxYwgGRQQspQOYvEP48BpYePP3DO34b+wUh8=;
 b=guXG00FY2FyAfsdvOhCPkrFkV+czD+pwh6gJPvp7poFq1KcPZGqtMU545Mv6Uvr+Iw
 2XMtWYyvmzpkdQUQE4m2SBL3jW07Blp1fTzdjGcvjDAiSEBJxxFkM5DgIop4gQy0ztQ2
 A6fpwD3Ncp/dLJmXJHfijR8mdtqPZeVbNk7vdqycSPwF9PhKNTze8KILU+gfDTgtNSBK
 zth70ZijrNcr8Efe7wfykJLHX1SIhLLxndP5wKFj3nhIfxsROSv0pp4h37z2iFigGJ4f
 LeHpD9BThaJpWjlGmIDjJNpCUPHlj75SxsVF/EXSjUp+BKoSabuc5R1eB3q+3XFcirxJ
 CnHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797407632; x=1798012432;
 h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=YY+oQnNaxYwgGRQQspQOYvEP48BpYePP3DO34b+wUh8=;
 b=0JM7PS5rMHtjCSb0YOPAsZ1CRCNg/iJ07Mw2h/oFCAOACOIS73KadHW+wz3ud4lCU2
 VuvcNCnxKMerem84Gw7gpsMlN5HufPxF9b5Doh9TZAkup9Iqo2ELw7iHiAFY1yUaumuh
 I6SYbGYKL84Mlw31Ts98sy3CKrUZEUJzjC9irsu0Yy/z+CO5Qn1f2zYIAvaEu2HIkplW
 kHTAWnGOEfE9AvIDsMPpF62bMeetk37YqQFMvEdyRMkhOJ6XWZMCQLU0D+eSuLqLtG3A
 cHW1wHPOnfgVQ77M3KGgs72nxVgK5jS4EIv977+5x7KJIA4xzzkfFkiorYDcLnMYfx6S
 4G1A==
X-Forwarded-Encrypted: i=1;
 AL+hErG3MCNDDMPbU0oO4q6Rt1FamXwxuMuzByfdDRLnqQMwiTZkEZZ29fHyQuCjYDY6Rb4xColMA8s5Tdha@nongnu.org
X-Gm-Message-State: AB4q+uGxTc6GGUF8NfHkpgmZwLSw5CfaQJ0jWHkw+aO3csOAR+uwqXn6
 s8nHvEvY4X/Qff+2LFO4CTVamgpFQV/sN4AfKwmNrB+8p9Ey4AGj+JZg+7kjT+MR3g4zleqc2C6
 WDzKq0Spk/KXrZmf77kyfV5u0e04iWw8LKEWAt5ebNa11K+81B3rkJtme
X-Gm-Gg: AZFdTZcVTbWcj7HaS8eHOvulR3MFLRtpeZnsLPmAHMdXZDvI2gkHmFmMmkNdcFfX6No
 UMlhozg8x/hwLN5BZ3q5frCh9nuI7226yCUUMP786CyCIS/fpmoJ6OLIoTuU2nvNiHDMq0i4ONc
 MgfJcn2Jjsv5FN2ArPB4sfNR/SZNmTN89zM8auJPcWmahZbaSYJVuyf6fS/ni5ZTNo4kpwh2iQp
 y2J2otHOZMDOsGCdVWyacdykikGH2CfwCt6BoHkADcHM1vsir8MEZXOObAEPUGG4gzfQ2B1S91t
 8UKIRke8k9lnt+8gMZNzNOXxyCNczUTtwGyBVkrZOJS4zwRZ13qvD7JatzKFlCvNr+4mYgleXZY
 XdMQ5PGZIcl2IrcB/sM8NrPsxjaliFch3CLGlS+5ZcR9lHblhLeTkKUc9
X-Received: by 2002:a05:600c:3b04:b0:4bc:1bc8:d17b with SMTP id
 5b1f17b1804b1-4bd92e3c30cmr30348855e9.29.1797407631908; 
 Tue, 15 Dec 2026 23:53:51 -0800 (PST)
X-Received: by 2002:a05:600c:3b04:b0:4bc:1bc8:d17b with SMTP id
 5b1f17b1804b1-4bd92e3c30cmr30348535e9.29.1797407631540; 
 Tue, 15 Dec 2026 23:53:51 -0800 (PST)
Received: from [192.168.0.9] ([47.64.115.32]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd9348a0basm27298745e9.2.2026.12.15.23.53.50
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 15 Dec 2026 23:53:50 -0800 (PST)
Message-ID: <7d6d4fbc-6765-46ba-ab67-10c992b4724c@redhat.com>
Date: Wed, 16 Dec 2026 08:53:49 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 07/15] mem-reentrancy: Abstract out engage/restore to
 functions
To: Peter Maydell <peter.maydell@linaro.org>, qemu-devel@nongnu.org
Cc: qemu-stable@nongnu.org, Paolo Bonzini <pbonzini@redhat.com>,
 Stefan Hajnoczi <stefanha@redhat.com>,
 =?UTF-8?Q?Daniel_P=2E_Berrang=C3=A9?= <berrange@redhat.com>,
 "Michael S. Tsirkin" <mst@redhat.com>, Peter Xu <peterx@redhat.com>,
 =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 =?UTF-8?Q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>
References: <20261215190627.3850482-1-peter.maydell@linaro.org>
 <20261215190627.3850482-8-peter.maydell@linaro.org>
Content-Language: en-US
From: Thomas Huth <thuth@redhat.com>
Autocrypt: addr=thuth@redhat.com; keydata=
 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
In-Reply-To: <20261215190627.3850482-8-peter.maydell@linaro.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=170.10.129.124; envelope-from=thuth@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -42
X-Spam_score: -4.3
X-Spam_bar: ----
X-Spam_report: (-4.3 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.523,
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
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Am 15.12.26 um 20:06 schrieb Peter Maydell:
> Currently the various places where we use a MemReentrancyGuard
> open-code the process of setting and clearing the engaged_in_io flag.
> Abstract this out into functions for engaging and restoring the
> guard.  This reduces duplication of code, and provides a place where
> we can put extra functionality that needs to happen whenever
> a guard is checked.
> 
> In this commit we define the functions, and convert those places
> which had behaviour obviously exactly identical to what the new
> functions do.
> 
> Cc'd to stable because a bugfix which we want to backport will
> rely on these functions existing.
> 
> Cc: qemu-stable@nongnu.org
> Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
> ---
...
> +/**
> + * engage_reentrancy_guard: Engage the guard and return its previous state
> + * @g: guard
> + *
> + * Engage the specified reentrancy guard, returning whatever
> + * its previous status was. If this function returns true, then the
> + * owner of the guard was already performing an IO or similar operation.
> + * The caller will probably want to log or trace this, and may wish
> + * to ignore or fail its action rather than calling into the device.
> + */
> +static inline bool engage_reentrancy_guard(MemReentrancyGuard *g)
> +{
> +    bool prev = g->engaged_in_io;
> +    g->engaged_in_io = true;
> +    return prev;
> +}

Just a matter of taste, but should the new functions maybe start with a 
common prefix? i.e. name them reentrancy_guard_enage() and 
reeentrancy_guard_restore() instead, for example?

> +/**
> + * restore_reentrancy_guard: Restore guard to its previous state
> + * @g: guard
> + 8 @prev: previous status (returned by engage_reentrancy_guard())

The "8" should be a "*" instead.

Apart from that, patch looks fine to me!

  Thomas


