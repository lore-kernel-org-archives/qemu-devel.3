Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3BC5606A322
	for <qemu-devel@archiver.kernel.org>; Fri,  4 Dec 2026 17:42:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=eV7FbZM5;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=sIopIjXf
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZXIe-0001OR-Bs; Fri, 04 Dec 2026 12:42:24 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <clg@redhat.com>) id 1xZXIc-0001O1-Iy
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 12:42:22 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <clg@redhat.com>) id 1xZXIZ-0002Ed-EQ
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 12:42:21 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796406138;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
 bh=POPNdvl04EkAxoEI9N2Py5ovkhCv8m2rio3SPBQiA24=;
 b=eV7FbZM5qAAvgDcAWCeyrc200Hba+vo99u8h4nXhJ9ZkEzsE5NB/6gmeQmLsKejzyCVHXT
 3tqn5ABRdiXxJ4jaLgbO4rvuLWk+NC/MIQvIpSb0gow7AH993siYVegqFmiiUap1WAJzs2
 0jYm2Wy23G4TtDzoPSehUc/d64y3YH4=
Received: from mail-wr1-f70.google.com (mail-wr1-f70.google.com
 [209.85.221.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-433-F8yG9uXoMW6GEdFOtCWTeg-1; Fri, 4 Dec 2026 17:42:16 +0000
X-MC-Unique: F8yG9uXoMW6GEdFOtCWTeg-1
X-Mimecast-MFC-AGG-ID: F8yG9uXoMW6GEdFOtCWTeg_1796406135
Received: by mail-wr1-f70.google.com with SMTP id
 ffacd0b85a97d-48e0ef019a4so919386f8f.3
 for <qemu-devel@nongnu.org>; Fri, 04 Dec 2026 09:42:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1796406135; x=1797010935; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:autocrypt
 :content-language:references:cc:to:from:subject:user-agent
 :mime-version:date:message-id:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=POPNdvl04EkAxoEI9N2Py5ovkhCv8m2rio3SPBQiA24=;
 b=sIopIjXfGqNFdY9FnA4v2jXXzj8xD6xrejdACOGYWvjsb967Jy/PI6K8jMkwdsy3yo
 1iSezUHoZIK9KKRDalhyBIFtyoHIGWjy2VHCJTFcj5EMn2zlJvBtPkKN/w1VPrfHargA
 5wW8zlX8qLQ3T+ivcComf692t7By0J3fR3MqzEijNRpgXZGHGsBh5fOFY9TuNIlyRiPP
 4MBEQfcCISCZAVyDOXJNbWeCcKCNLzytYAACt3ZLRrDPMioJIcA6bXRJYLA5tqkqLJt2
 9G8oUw/Xt4iK71zPxyNc7Os1YeoQhr0ZGEPnCsd6pIOnyFlPsvfYbwEckwYUP0KTJPns
 bh1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796406135; x=1797010935;
 h=content-transfer-encoding:content-type:in-reply-to:autocrypt
 :content-language:references:cc:to:from:subject:user-agent
 :mime-version:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=POPNdvl04EkAxoEI9N2Py5ovkhCv8m2rio3SPBQiA24=;
 b=j/LHZFfy12wtoml7KEoeG4ByRVTNZH7B4A56YArZ6IyMrJCT0eGShW2hKjETsBMT+3
 6TRCkpkXh1c9otZPCVsubd2GOd5vAfxtGQoNkkUhJYUSOmrZ/xfzrNK2IlRCPHQ1HvMn
 NXUWTBv2OyEqnNeww4/hZRyJY2njPdYYcpnD8PONyPNj8YcoPxIiwS9jxSoPiYDSyljh
 3TT3xdozjLNLR3vhikKNfR2RsE2LFHZCDb1ZtFjzeYk+kZ3z2hpTPh6UuDFx+9vWm+xa
 Ye5r/JDCsawz3G74z88z06LPQAFI8hK6nBPegHIxTz4efA88P7yVJEBSQjVnhHhMpXoP
 4CJw==
X-Forwarded-Encrypted: i=1;
 AL+hErHiqESGbL2Fr8zzvD122yBhMzvEqy/jQdoO60XF+sXs+pedZXxBFcBLYiV9zc7qQovgaG05Q4fb5Tmz@nongnu.org
X-Gm-Message-State: AB4q+uH0fGrSie9zqIhG5txixW8nMvBPTYdnvJFtMT8qCpVQ5BT8+FGW
 UwROMi+FYj09YfYvA7sEwy674Dg1XqJ14lWthFaGUTJv4KX26yx82donW2ktpWvp94ssWdlQXP7
 L3KZ9Ic06HssEsdv5SgqBbF75FnHeGA4zzzQrOA/4oqjS6E3+NPQNOVtB
X-Gm-Gg: AZFdTZffWWBTiS2cLGYA288r3qNrvE8pfbahLDMO+Jwz2Ri79MUSZOk/Oh1Jc1e7EIl
 zDn3oCL30+6axJf2/uTSw8vjFEfAyOrVJoVHhQhLTvTImcJ9xodINsc0if6TFrCSEEPBeBDgh4x
 go+W1hxIvmr2GfShNwwLA9R2WiYVzHG128uIdn/o2k6jGpv638Jq1hXCcw0gQNMdoz9UCwyEwjh
 OG6uOLWYDCBKHcnzzUR+rd4n1B9GKPM6Sq+xKOseD9V7QXMtQsji3Be/MlECaIiIwk3R0nKjly/
 4aVqXIGyU7h3sV56LdnCLdewmvNZgdX+/WWYEdrAuhZikIwXbhbznHd+tIhizx0lepHpy8lRSCn
 gdozXfSjKynH41kk34bcp6CeDb1m/mF3tfbvsQjiF2wjCMNbzqdd84jYdONGnvT35ecC+XF+TDO
 1qG+rONyUuFfKb
X-Received: by 2002:a05:6000:2997:10b0:4ad:5e91:8fcb with SMTP id
 ffacd0b85a97d-4d1e974df54mr4403309f8f.25.1796406134765; 
 Fri, 04 Dec 2026 09:42:14 -0800 (PST)
X-Received: by 2002:a05:6000:2997:10b0:4ad:5e91:8fcb with SMTP id
 ffacd0b85a97d-4d1e974df54mr4403282f8f.25.1796406134338; 
 Fri, 04 Dec 2026 09:42:14 -0800 (PST)
Received: from ?IPV6:2a01:e0a:1292:d530:adab:2c08:97de:c619?
 ([2a01:e0a:1292:d530:adab:2c08:97de:c619])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d16e1a604csm5267571f8f.4.2026.12.04.09.42.13
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 04 Dec 2026 09:42:13 -0800 (PST)
Message-ID: <7c80b9a2-5a6d-432e-82d6-a6517bcfacca@redhat.com>
Date: Fri, 4 Dec 2026 18:42:12 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH v3] vfio/pci: Wait for RTX 5090 firmware after reset
From: =?UTF-8?Q?C=C3=A9dric_Le_Goater?= <clg@redhat.com>
To: "Gustavo A." <gustavogyn@gmail.com>, qemu-devel@nongnu.org
Cc: Alex Williamson <alex@shazbot.org>
References: <179633817067.680876.16902876821555166101@gmail.com>
 <10e9a5c0-383c-451b-88d1-bd71aac9ece6@redhat.com>
Content-Language: en-US, fr
Autocrypt: addr=clg@redhat.com; keydata=
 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
 uVKe8BVz4atMOoktmt0GWTOC8P4=
In-Reply-To: <10e9a5c0-383c-451b-88d1-bd71aac9ece6@redhat.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=170.10.129.124; envelope-from=clg@redhat.com;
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


>> AI tools assisted with this patch. I know QEMU declines AI-derived
>> submissions without an exception, so let me know if an exception makes
>> sense here or if these findings are only useful as reference for a
>> clean-room patch.
> 
> There are no exception to the policy. But it evolves with time. Let's
> work on cleaning up this proposal, without AI please.

For the next version, please read :

   https://lore.kernel.org/qemu-devel/20261204075824.1776941-2-pbonzini@redhat.com/

Thanks,

C.


