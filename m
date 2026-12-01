Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2369D606A31A
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 12:19:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ECi8JT0l;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=jRCRS3x9
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYMpE-00039w-St; Tue, 01 Dec 2026 07:19:12 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <thuth@redhat.com>) id 1xYMp1-00036E-KI
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 07:19:00 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <thuth@redhat.com>) id 1xYMov-0000TT-Rt
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 07:18:56 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796127533;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
 bh=OUCjOtC12mko1SGd2GkJKR3F378cnnT/Z73afWL59H4=;
 b=ECi8JT0l5iANp618r8HTa0FQNUBk2rGwkNg8FV4sWEV2i74gN9uNXlVnwaEGqOUomo1yZZ
 8FD3BQ0WTYHmLWxM61Vy6tfzSxUE3zrGuRmEzYPwgwZwcvFJxtpgD4wkwHf3UNZN8CDyS7
 I0DA0+ji0rCJyvxekXIrfzfUuagtziA=
Received: from mail-wr1-f70.google.com (mail-wr1-f70.google.com
 [209.85.221.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-231-pXWL0k6_M86r4xgNXe7xgg-1; Tue, 1 Dec 2026 12:18:36 +0000
X-MC-Unique: pXWL0k6_M86r4xgNXe7xgg-1
X-Mimecast-MFC-AGG-ID: pXWL0k6_M86r4xgNXe7xgg_1796127515
Received: by mail-wr1-f70.google.com with SMTP id
 ffacd0b85a97d-499ca65ae87so5603046f8f.1
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 04:18:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1796127515; x=1796732315; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=OUCjOtC12mko1SGd2GkJKR3F378cnnT/Z73afWL59H4=;
 b=jRCRS3x9brkV92//kr3xaQKW9Jp+pAb4GHaiqucA03D+YKcBjHkMQIiC7lj98K7FK8
 RIdCOtRYwBQGDt6ES1JIjbp9N2NlOxoCoGBoI7vzDYOl5gxG5xQeAl8tftKIp5HBh/IP
 h4N4y4fAlUfu6pau8DSxA1LgiKRQuqZMhwc3C6G9mBfX5dJX7gT6HJcH9VGljCljwGpQ
 rsjT4hN+1rG4g+dV2KU+ovhH5VOVQ8D3DAPMlxtQpB5dfrtVpYjEVopa3+GhsDgx4s5Y
 RkP7zXPipyKK2UsE/mxN3PM9/n7QfEDIREsqtA8cHZfYHZ+IjZkeEGJ5uhnzeDdnIwSY
 PBIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796127515; x=1796732315;
 h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=OUCjOtC12mko1SGd2GkJKR3F378cnnT/Z73afWL59H4=;
 b=yhvLKbZLJjsN3/uZUpAoKTtIkrmZaA+xxk9oX9yTNLxKeH3sRSxUoKJI1c0ijGOlim
 2OpTonDuJTCUF8QQOb6e6M/m4CZQBtMBydKJrSYAmakC8t4qUjpj8TL+miHkp7PaJTSS
 kRm1NvCplGmN5F0J1WqTDMLcsFjNJ+jv3VqFvaDf8lTlfJS4C7/rwEN6Pdsb/AM58Kl/
 VJhrDP0kCb61ydtVuUP+tE48GBlpVz7HAR1gZSp4TYLB+P9k+ShZ41E1/QPCh/ux9HDF
 Khka1q/ssVrVJfeW/S1DGHSujHPnc5DennpnHcM+HfSMns+SNrpNdUv8tdfSlz7nsElN
 ss3Q==
X-Forwarded-Encrypted: i=1;
 AL+hErFeA2vz9O/Vc28mA1VDHxB7X2tmzwj28FHzKCiApbMF0bdBv9YjzjrosSrupk7aapaSwRhpKNEkY71L@nongnu.org
X-Gm-Message-State: APuU4Z+B4sLa3lzrQ71BXRTWuIvosjydUmbSah2FfZcxSCMcwPGYg/Xn
 N7TWjT6k8LUkJD0uNEJkUXbYikYPa2bFbnP+KTy6W+HE5XvAWsZX4ZWN1GQjqZZzNVzAWbGKJFe
 +AjNYM7dcUGTUKZ+J7JfkHoXleihxmPvKFZypiDVPZh0QB8DEQ+fsPTQF
X-Gm-Gg: AZFdTZcc/NXfSTWuOCyGkjWmBkZqHcc1sjk5tlua4Fy3QCYcMVorQ38FtQVc30Hnmaq
 KwRm5u9W7On05BzZvjn2kOMa99GVH3nElZwYi6i4UYVuKeM+mHy+1j5I9ndKkm3vI2adsvbyCCW
 /huo8o6R1bmERtnDAzjbb2lHKv1itCaWLeouQv79S11tjr+/J0hZCyDPhYbrnuV6Ct2wBM58RvC
 3+VyRRdm+8zp3GIg0Yz8mviERQ4q7IhY7ghR+fMxsGO56z4ykjZf4TkZhYFzlYs8joCvo/pfFKO
 XANX88bWvYtqQCkp2hbGiSa2dihBsur6JwJ3oVUS84SNj3T7P3oRx5rZG1SouwuNaTcEzNOM1W4
 6PI2Zd/rGeEyuyWPAH+wOfgLY3f1ol5pNDZ0FzJcfRReF
X-Received: by 2002:a5d:59c3:0:b0:491:632f:2c8f with SMTP id
 ffacd0b85a97d-4aa4e01e2e6mr88095372f8f.2.1796127514782; 
 Tue, 01 Dec 2026 04:18:34 -0800 (PST)
X-Received: by 2002:a5d:59c3:0:b0:491:632f:2c8f with SMTP id
 ffacd0b85a97d-4aa4e01e2e6mr88095312f8f.2.1796127514378; 
 Tue, 01 Dec 2026 04:18:34 -0800 (PST)
Received: from [192.168.0.9] ([47.64.113.95]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab65cb4341sm69792825f8f.4.2026.12.01.04.18.33
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 01 Dec 2026 04:18:33 -0800 (PST)
Message-ID: <edfa9615-8610-43a8-be36-c59d42f9888a@redhat.com>
Date: Tue, 1 Dec 2026 13:18:32 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH for 11.2] tests/functional: update to newer sunxi kernels
 again
To: =?UTF-8?Q?Daniel_P=2E_Berrang=C3=A9?= <berrange@redhat.com>,
 qemu-devel@nongnu.org
Cc: qemu-arm@nongnu.org, Niek Linnenbank <nieklinnenbank@gmail.com>,
 Peter Maydell <peter.maydell@linaro.org>,
 =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Brian Cain <brian.cain@oss.qualcomm.com>,
 Strahinja Jankovic <strahinja.p.jankovic@gmail.com>,
 =?UTF-8?Q?Alex_Benn=C3=A9e?= <alex.bennee@linaro.org>,
 Paolo Bonzini <pbonzini@redhat.com>
References: <20261201120644.2591936-1-berrange@redhat.com>
Content-Language: en-US
From: Thomas Huth <thuth@redhat.com>
Autocrypt: addr=thuth@redhat.com; keydata=
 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
In-Reply-To: <20261201120644.2591936-1-berrange@redhat.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=170.10.129.124; envelope-from=thuth@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Am 01.12.26 um 13:06 schrieb Daniel P. Berrangé:
> The recent update to 6.6.44 kernels did not survive long, before
> armbian purged that version from their download site.
> 
> Update to the newer 6.18.65 version that is the newest version
> published which has 'linux-image-current' kernels for sunxi.
> 
> The newer kernels do not detect a gmac device, possibly due to
> the driver being disabled.
> 
> Signed-off-by: Daniel P. Berrangé <berrange@redhat.com>
> ---
>   tests/functional/arm/test_bpim2u.py     | 26 ++++++++++++++-----------
>   tests/functional/arm/test_cubieboard.py | 16 +++++++--------
>   tests/functional/arm/test_orangepi.py   | 20 +++++++++----------
>   tests/functional/arm/test_replay.py     | 12 ++++++------
>   4 files changed, 39 insertions(+), 35 deletions(-)
Reviewed-by: Thomas Huth <thuth@redhat.com>


