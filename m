Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DF30606A322
	for <qemu-devel@archiver.kernel.org>; Fri,  4 Dec 2026 15:28:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=dK7tJ8eB;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=dIChihXu
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZVDC-0000Pd-JW; Fri, 04 Dec 2026 10:28:38 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <thuth@redhat.com>) id 1xZVDA-0000PF-FG
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 10:28:36 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <thuth@redhat.com>) id 1xZVD8-0005TJ-Od
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 10:28:36 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796398113;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
 bh=KzBCHLxNWrflHU49E22ua13CZVsP/237LWY2qqXdcUA=;
 b=dK7tJ8eB0BI5KzFnnkPXcclByfu3U78VnkQN7fSsmBYTDN6j5HHw4HP+f45Uo+jRUcImA+
 Ng37N6OMfVU59AoVd7kw+rrC0oF9xRrpThAoVwF6Wv+oHdyrh8ZoDZGC6bYCJGatUdrS6H
 vsHXidixzT6KUJuH08XpnIqDGFxQ9CE=
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com
 [209.85.128.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-457-02WZj61eMd-0ZPd_5Tubxw-1; Fri, 4 Dec 2026 15:28:31 +0000
X-MC-Unique: 02WZj61eMd-0ZPd_5Tubxw-1
X-Mimecast-MFC-AGG-ID: 02WZj61eMd-0ZPd_5Tubxw_1796398111
Received: by mail-wm1-f70.google.com with SMTP id
 5b1f17b1804b1-4a359c7f47bso8618005e9.2
 for <qemu-devel@nongnu.org>; Fri, 04 Dec 2026 07:28:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1796398110; x=1797002910; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=KzBCHLxNWrflHU49E22ua13CZVsP/237LWY2qqXdcUA=;
 b=dIChihXu9pEU+AjsRQCm2aLL52hiuTYVPI+Vim8Biw/qMdlM30HNcdPf4fQwSHXh8r
 eWkupzVtvzUYD2tJkGLTGwZus7toliEhpAb6EOXR8aYWkdeN7zn7zjR2fiY/xcljY3UJ
 r+7uK9NfTc+FktD+1KM2PQCRCsNaioItkDDK6NVVxVkwipFRYCVMUMVT3BOulooiBC++
 FxI6aXKthp0AThDkP0Qm0FA4eTjXZDLDub/zoVzEB6cMri9Lf2w/lEH2I5lMoy1kNTn0
 VS3fskt29tBBrPC9uVHCnUCLzdogOW/lDCPNcT+i4109C6OX3dq6DdIw/HOwoS2kaZnp
 TthQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796398110; x=1797002910;
 h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=KzBCHLxNWrflHU49E22ua13CZVsP/237LWY2qqXdcUA=;
 b=yhn0ySlESR8lozEuH55VPBzvwa0tOTgqLoBMjO6fcmwMMfu9Q0HeK3nXHdWya03aEU
 6OLoohfYlyXHz0WriucVnHreylGssHK01Y8lw5OpAPWX6+tcPMZr3qkhJNE+KAIbGU/s
 AIlmfcvbd+WtSLFVpAvMEDHoyuUUX+Cu4pdIy1wfOyaeUAsm2VcOccCBiGqI2IO3UkY0
 CHYSeRO43yfxU5/fJZQNBBNtjnVVUzDZkWUry/uCaN3aqYIE7Qb7S1OGgzeYgjsW5ON0
 SPdVpERwapTxkJRhQFaM9thaAfLWmDNV17dJs9mSiW7spnl/dqnjJ0O8uJd0h6WRxyc3
 f+Og==
X-Forwarded-Encrypted: i=1;
 AL+hErHEuwcypkMZYVtNaiFaRjBlf4UhfmPy7+TMSRz5bp83mpk8u4Lm/j9byJ7xV55iJ6bPmBqdwj28p0/z@nongnu.org
X-Gm-Message-State: APuU4Z8kKYEvFzpY1kRT9IvG66eUSaZgSHc/COgbDQPrwT6fxm9im/dU
 FNbpHZYoyggmZooNH2OALdep8HBAcKyUz/r0lp/1T8sGcFLIsoegvHQ4ZaCGrhQZssRe7p9Jx5B
 OGnpxYVS6NRMn5hdtN367X9v5Z9p7LRO5SeSQSTbrtntd8MZyRYbBaroZ
X-Gm-Gg: AZFdTZfbPAWkLMy5lX6Oa6xbynx5ZG8fOEeyto3+X7QtaM4iiGjjmgF50oUlwcjza/6
 2RvD6cFEWk99ep+5dOBZZS3IIbuIcoIqdq0qZkJ3VLNcb3+MCQQOowwUzzCutHKrG4kTdfYIAfC
 YmQEqy0eqqOUgRjMKP8NvNiCRLzU0jwIT2sEv4Si6k4U3G129Sag7Kj+Wa7J8qs5H5WD2Kumf2x
 DwzB5eEEFZQqmVX5NzW0H6yVVftBR9JWsxotiLMl9MtPbEJhy7Sduhp27ARcqcTlsQt6a/rM8PU
 xJnl4DwaSoky+fgLfLW++70VlRMmg/lOLadfO+aVnse2N0EqTc+XzV8l9F0spJ5DDu2tRH1tYnl
 I+YQmJyKXi77F7PneX4Uw4if7bguMmrz+Cye8nA9kbWHF
X-Received: by 2002:a05:600c:b96:b0:4bb:8636:dd7d with SMTP id
 5b1f17b1804b1-4bbeb8c050bmr51102515e9.24.1796398110693; 
 Fri, 04 Dec 2026 07:28:30 -0800 (PST)
X-Received: by 2002:a05:600c:b96:b0:4bb:8636:dd7d with SMTP id
 5b1f17b1804b1-4bbeb8c050bmr51101905e9.24.1796398110143; 
 Fri, 04 Dec 2026 07:28:30 -0800 (PST)
Received: from [192.168.0.9] ([47.64.113.95]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbe00792c9sm170518935e9.3.2026.12.04.07.28.28
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 04 Dec 2026 07:28:29 -0800 (PST)
Message-ID: <3dcbeb69-7d33-4daa-ba59-6b6c3373d36e@redhat.com>
Date: Fri, 4 Dec 2026 16:28:28 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 5/6] hw/usb/hcd-xhci: Use timer reentrancy-guard API
To: Peter Maydell <peter.maydell@linaro.org>, qemu-devel@nongnu.org
Cc: Jason Wang <jasowangio@gmail.com>, Stefan Hajnoczi <stefanha@redhat.com>, 
 Fam Zheng <fam@euphon.net>,
 Manos Pitsidianakis <manos.pitsidianakis@linaro.org>,
 =?UTF-8?Q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>,
 Samuel Thibault <samuel.thibault@ens-lyon.org>,
 Paolo Bonzini <pbonzini@redhat.com>, qemu-rust@nongnu.org
References: <20261204131946.2175006-1-peter.maydell@linaro.org>
 <20261204131946.2175006-6-peter.maydell@linaro.org>
Content-Language: en-US
From: Thomas Huth <thuth@redhat.com>
Autocrypt: addr=thuth@redhat.com; keydata=
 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
In-Reply-To: <20261204131946.2175006-6-peter.maydell@linaro.org>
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
X-Spam-Status: No, score=-17.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Am 04.12.26 um 14:19 schrieb Peter Maydell:
> In commit f91b0544fe1 ("hw/usb/hcd-xhci: Set reentrancy guard in
> timer functions") we manually applied a reentrancy guard in the
> xhci_mfwrap_timer() and xhci_ep_kick_timer() timer callback
> functions.  Now that the timer API supports automatically applying a
> guard when it calls a callback, use that instead.
> 
> Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
> ---
>   hw/usb/hcd-xhci.c | 20 ++++++--------------
>   1 file changed, 6 insertions(+), 14 deletions(-)
Reviewed-by: Thomas Huth <thuth@redhat.com>

