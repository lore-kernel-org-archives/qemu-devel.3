Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 620D4606A31D
	for <qemu-devel@archiver.kernel.org>; Tue,  8 Dec 2026 16:34:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=B/py8Myd;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=EOeqJGUo
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xay8k-0003ah-FS; Tue, 08 Dec 2026 11:34:06 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eauger@redhat.com>) id 1xay8i-0003aL-P3
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 11:34:04 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eauger@redhat.com>) id 1xay8e-0001k8-Tb
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 11:34:02 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796747639;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=9YbKQCdfb68IlLq+a3gboqxwXE2LBcoPU3BtB+xcIIU=;
 b=B/py8Myd0ZT2SuXsiKEmwymuX+VH8uhHH7szQFaqZqjHoL4CP9ssv08Axvqpf2K3RdAF4+
 j+Pi900EbbnDCF5hTdNqhwevhiqnzUKF4lqWt9UuacfMoTOgzE/3fMfT4uXz/z35ualLO3
 As80kwzMlQlO4YwiauWDCffbzBhu100=
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com
 [209.85.128.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-503-OseAY6fQN5C4lHIsSRp3kg-1; Tue, 8 Dec 2026 16:33:57 +0000
X-MC-Unique: OseAY6fQN5C4lHIsSRp3kg-1
X-Mimecast-MFC-AGG-ID: OseAY6fQN5C4lHIsSRp3kg_1796747636
Received: by mail-wm1-f69.google.com with SMTP id
 5b1f17b1804b1-4a0284121c6so50114625e9.3
 for <qemu-devel@nongnu.org>; Tue, 08 Dec 2026 08:33:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1796747636; x=1797352436; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=9YbKQCdfb68IlLq+a3gboqxwXE2LBcoPU3BtB+xcIIU=;
 b=EOeqJGUo4dvoIN9yFIsCJMaOQQgCV7lPG9w4+Lt+nxj/ZohE+10ykhIibLt9oSK1ik
 ccsAu9UKeWUTSja9DlflIblV6Jzfgue0IRE3FzCTuv5zkPzP2PklVVbJFGDxyf6pa5cc
 bbHqTZ0kMwJMtWEUDwGvciT3mhuxmD7WA6ABGCdrNljDeR8fpdwzM/uht9b/WbUiPYM2
 w+eAmMfLZm0yvxw05gyJpnkXLOpXU71XM6uIdqdcNJ9jykieHZXY/R7H0p7TE4W/B1eK
 fYGfjO/tJ2MvUmQwgVTCkd8mvdh90QaaRF63L86pFA9U/A/OqXiXJWcOw/ZC5WO2mph4
 rhxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796747636; x=1797352436;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=9YbKQCdfb68IlLq+a3gboqxwXE2LBcoPU3BtB+xcIIU=;
 b=y2m7rxizCM16vyvpR+iGAntH+BJbAmDw5tRYHNNRISAYbWX5rbB/xBg9q7hPix0Ihv
 OkhtW/5E/bkrSavz9MjaWM9t+KKSOWia4kNWiF9GGWkKy8vrs1hKen1FaJEj7MRksXHc
 EglwHlGsba9N+Uy5DA6OxY2O1iYNaB97K32yOOUHNBXnDRI89zGJ0b43d2FEtAShEc44
 /mvAJULz9MVB1SXLeFo7DCjTKZ9y2V2tI/UgLR8KoSoihOxgoAH+msbo4jbjP0t4Pybf
 VMoXEM6WjurJLtRLcbwBolQl79RYbbeGBps8WP4XVwSKBOsLdS/HoQ8HqeaNr7zntX/x
 Qjsg==
X-Forwarded-Encrypted: i=1;
 AL+hErFt8Rd/dCncXDhdko+Kz401E4Cl158/qTDGCwIY/lMbRp1ZRIeX4AzjqIbPlLz4UT17DgF1v1hgCyTs@nongnu.org
X-Gm-Message-State: APuU4Z8E94T8oaL6k7D3kuELR6jr1NFM4WOQpp14Yj9uWKCSCXdJzll6
 UuYFLobQMj+qqqDmk14ouGdpGWmTcRoo2tpWcfYjlm6rcCsnieMxiK9hmcqpwYZLHDy6iKwY07B
 AYA6zlLiRv8Rx+me3xZVqXnw1vZKrdUjBTChvFV8mOvbooRTWDionAeLj
X-Gm-Gg: AZFdTZdNYBBLqt8m2fihedyRQUa11xzjCNSLtcJ8/kuCXnyEiHBPAeYPOOqOU+hZUiG
 YPzF6R1LeSB2hkU0zQG7mLCEWUIvB8hNAbSVjDYuJ+FBcwUK7qil2FSilmtV2aeS/t1hlbwi/Zz
 OT/bPsAPDluUKwaW12MjZ/sVeruV1Naz3Kw5ACWRa3FMNAIukqWzS++bb9JNpKKyorYxzgbJKfH
 7UmmIg/EQwStZpPp1f1gBuxvqRMipyb/uBW0GOGccNlqdqG7nQLZ8NiA7ygbKYMHi1bxR3w8m9w
 gLDHmnVASXI6nA1rBRcDeLE6djKj5YOxidwa9yxnEe/YdCPxMPkh5Dvi/8FA1AtlzzjsDuTsMCd
 UneRd1S65eHGsM1T/QNw2ONqAQRw/2oIF4KEqvIKzNtSBQ+QGB26Lz1UUuvvFwICVs4aziEnTPX
 QM3JmDXvHFJNj9GAI=
X-Received: by 2002:a05:600c:19ca:b0:4bc:4a5:e2de with SMTP id
 5b1f17b1804b1-4bc04a5e404mr97537285e9.1.1796747635899; 
 Tue, 08 Dec 2026 08:33:55 -0800 (PST)
X-Received: by 2002:a05:600c:19ca:b0:4bc:4a5:e2de with SMTP id
 5b1f17b1804b1-4bc04a5e404mr97536765e9.1.1796747635566; 
 Tue, 08 Dec 2026 08:33:55 -0800 (PST)
Received: from ?IPV6:2a01:e0a:f0e:9070:af16:8320:54ea:4bc9?
 ([2a01:e0a:f0e:9070:af16:8320:54ea:4bc9])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc07f60385sm110628225e9.4.2026.12.08.08.33.54
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 08 Dec 2026 08:33:55 -0800 (PST)
Message-ID: <c6045431-ee21-42fc-9663-72fba4f6d573@redhat.com>
Date: Tue, 8 Dec 2026 17:33:53 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v6 20/35] hw/arm/smmuv3: Fix ATC invalidation command
 checks
To: Mostafa Saleh <smostafa@google.com>, Tao Tang <tangtao1634@phytium.com.cn>
Cc: Peter Maydell <peter.maydell@linaro.org>,
 Eric Auger <eric.auger@redhat.com>,
 =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 qemu-devel@nongnu.org, qemu-arm@nongnu.org,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Chao Liu <chao.liu@processmission.com>, Chen Baozi
 <chenbaozi@phytium.com.cn>, Jim MacArthur <jim.macarthur@linaro.org>
References: <20261114154623.3599750-1-tangtao1634@phytium.com.cn>
 <20261114161915.3647430-1-tangtao1634@phytium.com.cn>
 <axGRiAswqP2DSflz@google.com>
Content-Language: en-US
From: Eric Auger <eauger@redhat.com>
In-Reply-To: <axGRiAswqP2DSflz@google.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=170.10.129.124; envelope-from=eauger@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -35
X-Spam_score: -3.6
X-Spam_bar: ---
X-Spam_report: (-3.6 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.838,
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
X-Spam-Status: No, score=-17.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/3/26 4:58 PM, Mostafa Saleh wrote:
> On Sun, Nov 15, 2026 at 12:19:15AM +0800, Tao Tang wrote:
>> Report CERROR_ILL for CMD_ATC_INV when SMMU_IDR0.ATS is zero, before
>> checking the target SID or whether the issuing interface is enabled.
>>
>> When ATS is advertised, ignore the command if SMMUEN is clear in the
>> issuing command queue's register bank, as required by IHI 0070G.b,
>> section 4.5.1. Use the queue's sec_sid for this check while retaining
>> the Non-secure target for both Non-secure and Secure command queues.
>>
>> Fixes: dadd1a0809b1 ("hw/arm/smmuv3: Queue helpers")
>> Fixes: f7f5013a55a3 ("hw/arm/smmuv3-accel: Add support for ATS")
>> Signed-off-by: Tao Tang <tangtao1634@phytium.com.cn>
> 
> I think this kind of pre-existing issues should be sent separately t
> make the series smaller and also ATS is not advertised with TCG, but no strong
> opinion:
> 
> Reviewed-by: Mostafa Saleh <smostafa@google.com>

Yes if you like you can send it separately. Nevertheless

Reviewed-by: Eric Auger <eric.auger@redhat.com>

Eric> 
> Thanks,
> Mostafa
> 
>> ---
>>  hw/arm/smmuv3.c | 15 +++++++++++++--
>>  1 file changed, 13 insertions(+), 2 deletions(-)
>>
>> diff --git a/hw/arm/smmuv3.c b/hw/arm/smmuv3.c
>> index 98e45e33082..716520d5eb8 100644
>> --- a/hw/arm/smmuv3.c
>> +++ b/hw/arm/smmuv3.c
>> @@ -1669,9 +1669,20 @@ static int smmuv3_cmdq_consume(SMMUv3State *s, Error **errp, SMMUSecSID sec_sid)
>>              break;
>>          case SMMU_CMD_ATC_INV:
>>          {
>> -            SMMUDevice *sdev = smmu_find_sdev(bs, CMD_SID(&cmd));
>> +            SMMUDevice *sdev;
>>  
>> -            if (!sdev || !smmuv3_ats_enabled(s)) {
>> +            if (!smmuv3_ats_enabled(s)) {
>> +                cmd_error = SMMU_CERROR_ILL;
>> +                break;
>> +            }
>> +
>> +            /* Check SMMUEN for the issuing command queue's security state. */
>> +            if (!smmu_enabled(s, sec_sid)) {
>> +                break;
>> +            }
>> +
>> +            sdev = smmu_find_sdev(bs, CMD_SID(&cmd));
>> +            if (!sdev) {
>>                  trace_smmuv3_unhandled_cmd(type);
>>                  break;
>>              }
>> -- 
>> 2.34.1
>>
> 


