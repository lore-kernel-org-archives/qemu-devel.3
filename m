Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BC13606A31A
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 15:19:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=NHl7PZbj;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Hyz8VnCO
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYm6w-0003ib-NA; Wed, 02 Dec 2026 10:19:10 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <thuth@redhat.com>) id 1xYm6r-0003iE-VS
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 10:19:06 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <thuth@redhat.com>) id 1xYm6q-000795-DT
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 10:19:05 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796224744;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
 bh=4Lp5Qu1Yv2f+YUqmcXz2oBnwmdDfc2C0/W+zh9Dexgs=;
 b=NHl7PZbjHLWO9TfdfogxZ5xchi01OEAxorQq7jtluYMJ1/9ReHlSLA29JhStWPX7B7LpUp
 bG9nTn1q80m1SGsJIaCT15gOVyfOg6rNjSWl92CK++pvUyaxYqqjSq4wY0Z5tRtSyKXBfX
 zo51a/4y1yDdo++4T2eOKTdyNJtezMc=
Received: from mail-ej1-f70.google.com (mail-ej1-f70.google.com
 [209.85.218.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-653-hexrOo9gPjGjHQ42yoJmKg-1; Wed, 2 Dec 2026 15:18:59 +0000
X-MC-Unique: hexrOo9gPjGjHQ42yoJmKg-1
X-Mimecast-MFC-AGG-ID: hexrOo9gPjGjHQ42yoJmKg_1796224738
Received: by mail-ej1-f70.google.com with SMTP id
 a640c23a62f3a-c50e035a2d5so1215683366b.3
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 07:18:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1796224738; x=1796829538; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=4Lp5Qu1Yv2f+YUqmcXz2oBnwmdDfc2C0/W+zh9Dexgs=;
 b=Hyz8VnCOELTpjjgHub0bGfMBtMalYEKNZthFvGzEjcPllTJhzejpw0VREkR1iCPGCZ
 kPzKlWOobriNwebvY1T2peJZnfE4Hzdpq0nwuNEa0XrneJGEDnXuuCjB9k43xSoUjIVZ
 5W6hg2l+31zvuEX4jaM4B0vMnMHt6b8qNO/L5LN0L+PW2jc2CR5ffuqS6YEZT7odbD4f
 5aGhwX5n4v0vDSZ9C6w4DvcQlkooVRMSkVqnCD1AlsLNL+yyORN+1txlTCw9ZUgSHF8a
 Pk3zY8oJj/lHBzQDnrjlwrPLzf+/uvY540bVf1jbIP5n3K0ZoufEhsdtgjCm6wf72XwT
 VlwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796224738; x=1796829538;
 h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=4Lp5Qu1Yv2f+YUqmcXz2oBnwmdDfc2C0/W+zh9Dexgs=;
 b=h5o51hVChmp7uiRyinu54UjsCN4FgX41lXiUnwazxuZfiVWS8u+ABBAWck0O42Hj2h
 lqVN1UqwRDcNbYJlNQCbYcdYrYcDcj0eIEm0eduQZ91kQdXJU2WITuK3PGDQYkIoLrtt
 rttabjb5lUwEB0/hgyzfxEK4Zxb/OOovMjH4zu0upGFM+HFnOfq4YeTDjrAKFFApjMwq
 l8rLvsOYiti8VJr2kGKASnxx+AhtCN+Nbv6Ug1iOzl8ZeiEeFP90juobwDLOeWdoAsWh
 yWOUcAIYq32SqbnibaGZdGvUgs2qzu1LTFzO13RSVIb1MS+9gEp8Tki6CLWnFG7vJmIL
 9B+A==
X-Gm-Message-State: APuU4Z8pZvjHYqUCVNUSW0Yz8HA6VZGkj/+q9HVPaLgkIBmRXPh3daFL
 tcC1Gi9LAZn3yIDsTViQDRa2rsEILGfvIqScEaczpsjRvSKB80FcpooydllrJfu73l0NOKr2V4I
 QvheVwn5HpMDegj+KhODmetV089tFxNspMnUhR7DWz2up5ksBZ7Hj8KUcHHFLriCKPoAEJUEfaC
 gP3xPlLwaXlX7tLFVKhjrjFII/kW2XnIBoRsZwiRk=
X-Gm-Gg: AZFdTZdiSwo/qUr1Zyhw8hNG2fVSdm5ZiMSXo59i0djxawJlb/tLogGOLGvy23JLTPR
 Eb7SjBjDrItniZhxElNlE5ii8tJwV8J++edezst+3DczS1y5Wpe9H3yV4uYAUBFhhECy0GI0glT
 AGt2TGjxF3ZQIKmno1Y3VKCbdz+S6QAe7qbdE6IrPEOEqbUwXCxnpOnyAMzeg/lRZW7HOntX2Fg
 KDAUP88qOL9FQrzC0y3ll47jA8loh1k9+XGNJxu5XlheEgeClCntpTYY7P8ONzMFV5ytNSW9hsZ
 DBpPkQ1t0Kd0RdkbMOwGwUcaVYv8E+Zj5OgP59HblgVWE/p1VxyLGrlgmjPzVI2vGfZ5NbofK37
 GhrrvVJpyrW7wBuRGc34CQv7De39kj2ndlelG64IBtw+/CHRe1DKXA9HB4nIkrpzFez0xkg3LQw
 rW84fecVl4cHIK
X-Received: by 2002:a17:907:96a0:b0:c51:3cf8:7d07 with SMTP id
 a640c23a62f3a-c513cf87f18mr3071017066b.29.1796224738122; 
 Wed, 02 Dec 2026 07:18:58 -0800 (PST)
X-Received: by 2002:a17:907:96a0:b0:c51:3cf8:7d07 with SMTP id
 a640c23a62f3a-c513cf87f18mr3071013266b.29.1796224737612; 
 Wed, 02 Dec 2026 07:18:57 -0800 (PST)
Received: from ?IPV6:2a01:599:11e:5427:2e1f:a7c2:40b2:f25f?
 ([2a01:599:11e:5427:2e1f:a7c2:40b2:f25f])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c513ae6841asm1369676666b.24.2026.12.02.07.18.55
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 02 Dec 2026 07:18:56 -0800 (PST)
Message-ID: <07fc01e8-09c9-401c-a022-b4f7e1177592@redhat.com>
Date: Wed, 2 Dec 2026 16:18:55 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 04/12] hw/s390x/ccw: Remove deprecated s390-ccw-virtio-5.1
 machine
To: qemu-devel@nongnu.org, Eric Farman <farman@linux.ibm.com>,
 =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Cornelia Huck <cohuck@redhat.com>, Matthew Rosato <mjrosato@linux.ibm.com>
Cc: Richard Henderson <richard.henderson@linaro.org>,
 Jason Herne <jjherne@linux.ibm.com>,
 Christian Borntraeger <borntraeger@linux.ibm.com>,
 Halil Pasic <pasic@linux.ibm.com>, qemu-s390x@nongnu.org,
 Ilya Leoshkevich <iii@linux.ibm.com>
References: <20251017133002.61410-1-philmd@linaro.org>
 <20251017133002.61410-5-philmd@linaro.org>
Content-Language: en-US
From: Thomas Huth <thuth@redhat.com>
Autocrypt: addr=thuth@redhat.com; keydata=
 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
In-Reply-To: <20251017133002.61410-5-philmd@linaro.org>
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Am 17.10.25 um 15:29 schrieb Philippe Mathieu-Daudé:
> This machine has been supported for a period of more than 6 years.
> According to our versioned machine support policy (see commit
> ce80c4fa6ff "docs: document special exception for machine type
> deprecation & removal") it can now be removed.
> 
> Signed-off-by: Philippe Mathieu-Daudé <philmd@linaro.org>
> ---
>   hw/s390x/s390-virtio-ccw.c | 12 ------------
>   1 file changed, 12 deletions(-)
> 
> diff --git a/hw/s390x/s390-virtio-ccw.c b/hw/s390x/s390-virtio-ccw.c
> index e1868eb7cc8..7be998168e8 100644
> --- a/hw/s390x/s390-virtio-ccw.c
> +++ b/hw/s390x/s390-virtio-ccw.c
> @@ -1121,18 +1121,6 @@ static void ccw_machine_5_2_class_options(MachineClass *mc)
>   }
>   DEFINE_CCW_MACHINE(5, 2);
>   
> -static void ccw_machine_5_1_instance_options(MachineState *machine)
> -{
> -    ccw_machine_5_2_instance_options(machine);
> -}
> -
> -static void ccw_machine_5_1_class_options(MachineClass *mc)
> -{
> -    ccw_machine_5_2_class_options(mc);
> -    compat_props_add(mc->compat_props, hw_compat_5_1, hw_compat_5_1_len);
> -}
> -DEFINE_CCW_MACHINE(5, 1);
> -
>   static void ccw_machine_register_types(void)
>   {
>       type_register_static(&ccw_machine_info);

I think this could now be included (for QEMU 12.0), and patch looks fine to 
me, thus:

Reviewed-by: Thomas Huth <thuth@redhat.com>

