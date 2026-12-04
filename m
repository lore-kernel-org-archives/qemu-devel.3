Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F9A1606A680
	for <qemu-devel@archiver.kernel.org>; Fri,  4 Dec 2026 10:45:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Ma+JJ5cj;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=reUT/bZw
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZQnY-0001sj-Sd; Fri, 04 Dec 2026 05:45:53 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <thuth@redhat.com>) id 1xZQnB-0001j4-A8
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 05:45:38 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <thuth@redhat.com>) id 1xZQn5-0000ic-Ex
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 05:45:26 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796381123;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
 bh=QXp9HNP9WCJQrep0ubEYTA51aRqsQf5l3XFz+IpkyE0=;
 b=Ma+JJ5cj5gCkhQfyXmWUqmTynO0MpgGKiXE1dBrjoAvKUXH75jUOZX23hPImDiMSvW+1yO
 viJ3b1aoEqMXI2ku6yiGFcisK8SZWtbgH1xLt0o/Uw6UbP93z8yfeVmhgsvg1dhotkmi99
 Bs0XdE08yGoaG/l/S7omKpunus5wMaA=
Received: from mail-wm1-f72.google.com (mail-wm1-f72.google.com
 [209.85.128.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-132-paQz79bIOv2fgbFlZn0PiA-1; Fri, 4 Dec 2026 10:45:17 +0000
X-MC-Unique: paQz79bIOv2fgbFlZn0PiA-1
X-Mimecast-MFC-AGG-ID: paQz79bIOv2fgbFlZn0PiA_1796381117
Received: by mail-wm1-f72.google.com with SMTP id
 5b1f17b1804b1-4a16dc2323cso5936095e9.3
 for <qemu-devel@nongnu.org>; Fri, 04 Dec 2026 02:45:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1796381116; x=1796985916; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=QXp9HNP9WCJQrep0ubEYTA51aRqsQf5l3XFz+IpkyE0=;
 b=reUT/bZwrBwWSHT6iW4U3XJlBsOLSGGm6HLZ4PKnSXunVxd7G6zczTEIqTDFq73VmQ
 mRubWdS7xVhUCILGeLpxTntf4zQWU4KcVRoQZOZkyL7mP0bpvBIUz6Rfmbfg8pPsZ+wm
 +pnV/ItfhPP3skuNyBTCSs/eaJJB7poO1nuhwQR3GlTM7pRlPgf9o8xfLJh5Olmf3Cd8
 AHLXh/pMBnAbSzZ0jgycbokE54Nb17I5jzk/2C7ZM1tLAl77C+mELJ0bIVJKuDZZ5oMm
 3bMxHm426Mki8Q/xEhMJrVlKSXY8pzhy2xOObzhhohKP+BtbXZb2PbMQqJiv6aQcmZbT
 0ofg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796381116; x=1796985916;
 h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=QXp9HNP9WCJQrep0ubEYTA51aRqsQf5l3XFz+IpkyE0=;
 b=gT9JuykSc7fVekISBpdWiSRKvPb0icO8UdT3JSv1qforqNCLer9KtcyEip/yZ4pDMn
 BYQpDqH7OnSc8gpC5D7cRYn9xSVTbXPt4yb5v7D+pFdfd1uiN0hpXfRG0S/PPEzgvGML
 DwDzBbYvVtE+gci6N9I3JMvaOm68Paf+gtr5j2Q4BL8yLiSU3Yu8T69unghwq69oFp+y
 7/LTDr5TYpak9VPfFGxCB00eqvd0dp6QzKtXtHYK8hgSEf8JbcjXVf/FJWliiqbzwP54
 JFkBbQYljekMt83BpkP1zsUzND8TqFip+pZbtmZTKdBMhNpVPOVnGZJmK2u64Hs1oV5T
 jOdA==
X-Gm-Message-State: APuU4Z9kgLBf6PshsuD8bjQAUbo9jhnB/1UaKIJJrzRgAHkiC0i6P4LS
 DFvXWXlhRgFFb8oRIkCtasJT5im3xJlxm8hVO8qJHXAEuoalOkEcqZhiSSjZ8gfscMWBDlbcoR7
 UxGAlfxWuycXF/LRsztWR7RiRFaPVK3wGiNFfFh/AULheBTGbwpP2Kmhs
X-Gm-Gg: AZFdTZdFMdKfntzIVUlv97GvWbCTWL7DZgsuxYzZ6xR5VJh9t5RR6hRVsaSz+ZkpshN
 R+edvnLKAcShs6R+8o4hqWQ2wSVy2lekKghiG2uuyGChlM0nWm7K2p0wsoVsO81YT+4o3xtdok/
 s7vxMnjJeStPR46PMp2BEjEiNLtY4TTLOW5x0W1N6dC/waGLjjS8C60ePr2RGcT1XYezNBjT4V+
 h9Qrr1BAdal0BK7+uhpWQpt98GaU9HIKbp1SWdhe2HBbfoorvnX2bMUya2KkPxzFloxCIdTVtTW
 pMGHfBhk/jjzRIaDhV43XyKwDxWiqQNjKmCBPZVQIRVCwKv9ZqukO5Bhj3hJzRdHSsVvyQ3dsz9
 aPdfRC5FyAFCDJmOtnj9dVNUuy/0o+bJQ/J8Ql3FiFYo=
X-Received: by 2002:a05:600c:4f89:b0:4bb:8e95:8ce1 with SMTP id
 5b1f17b1804b1-4bbeb8b9507mr30708565e9.23.1796381116585; 
 Fri, 04 Dec 2026 02:45:16 -0800 (PST)
X-Received: by 2002:a05:600c:4f89:b0:4bb:8e95:8ce1 with SMTP id
 5b1f17b1804b1-4bbeb8b9507mr30708215e9.23.1796381116210; 
 Fri, 04 Dec 2026 02:45:16 -0800 (PST)
Received: from [192.168.0.9] ([47.64.113.95]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbeb6c765csm30277195e9.3.2026.12.04.02.45.14
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 04 Dec 2026 02:45:14 -0800 (PST)
Message-ID: <bdb89ce5-d93d-420d-a66c-cf13fd9c737b@redhat.com>
Date: Fri, 4 Dec 2026 11:45:14 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: Security support scope of WHPX in QEMU 11.1.4
To: =?UTF-8?Q?Daniel_P=2E_Berrang=C3=A9?= <berrange@redhat.com>
Cc: qemu-devel@nongnu.org
References: <CAAy6j2jPxJxVSak9U0AzaDC075zzvnwz7W=voOaf9hTpGfWpSA@mail.gmail.com>
 <axKAeQ9nMQEWtAmQ@redhat.com>
Content-Language: en-US
From: Thomas Huth <thuth@redhat.com>
Autocrypt: addr=thuth@redhat.com; keydata=
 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
In-Reply-To: <axKAeQ9nMQEWtAmQ@redhat.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=170.10.133.124; envelope-from=thuth@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -29
X-Spam_score: -3.0
X-Spam_bar: ---
X-Spam_report: (-3.0 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.24,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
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

Am 04.12.26 um 09:57 schrieb Daniel P. Berrangé:
> On Thu, Dec 03, 2026 at 04:08:58PM -0500, Badie Triki wrote:
>> Hello QEMU maintainers,
>>
>> We are evaluating QEMU 11.1.4 with WHPX on Windows 11 x64 for an
>> isolated, offline Linux guest.
>>
>> Could you please clarify:
>>
>> - Is WHPX covered by the QEMU virtualization security support policy
>> in version 11.1.4?
> 
> No, only  KVM, Xen and Nitro accelerators are declared to provide
> a security boundary.
I just realized that the wording on 
https://www.qemu.org/docs/master/system/security.html#virtualization-use-case 
is rather unfortunate since it only mentions KVM and HVF ... we should maybe 
update that sentence there to explicitly list the accelerators that we 
consider as secure?

  Thomas


