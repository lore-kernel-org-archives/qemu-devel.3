Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17F25606A322
	for <qemu-devel@archiver.kernel.org>; Fri,  4 Dec 2026 08:24:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=G9DZr6Rl;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=VjM2L47e
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZOag-0000fJ-EA; Fri, 04 Dec 2026 03:24:26 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eauger@redhat.com>) id 1xZOae-0000f9-Pw
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 03:24:24 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eauger@redhat.com>) id 1xZOad-0005lr-4Y
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 03:24:24 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796372662;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=daG7wWeDRVNi2Z4Jn1lk+bmuQle95p/gfh5vZc8Tj9Q=;
 b=G9DZr6RlGuJaMsim8DCe5kqmQNo3V7omhlnrY2fHTz+72i6b2YJ4YAchqkzLlidpwTrjJ4
 n74JfzOianWMFq+hSSZu8uS5hQlo+JVyMiYgSXh+nViLehuwUliVZJ4xNBWFXPmvTKyslS
 hZc8XFBcmlWsnMFZsaunje/rmiRa7A4=
Received: from mail-wr1-f72.google.com (mail-wr1-f72.google.com
 [209.85.221.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-622-sQIkUuAVMYmdhCL0ZuUewQ-1; Fri, 4 Dec 2026 08:24:20 +0000
X-MC-Unique: sQIkUuAVMYmdhCL0ZuUewQ-1
X-Mimecast-MFC-AGG-ID: sQIkUuAVMYmdhCL0ZuUewQ_1796372659
Received: by mail-wr1-f72.google.com with SMTP id
 ffacd0b85a97d-48e0af48c18so455053f8f.2
 for <qemu-devel@nongnu.org>; Fri, 04 Dec 2026 00:24:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1796372659; x=1796977459; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=daG7wWeDRVNi2Z4Jn1lk+bmuQle95p/gfh5vZc8Tj9Q=;
 b=VjM2L47eDiEJHRKXeWGf80bfd7A8Boe3iGASWJcT0I7Glozb/7GAndzWOrpFhWeIbP
 0zrOXFhiB+Nf6jCH9WeNjQfThnOO+Cu/wHof5diu1jmu4vs9fk1utv1kF7LoQVHbjsq7
 KGybsFibPfo15X77jlw44HlKk4EH1O9r1hhhH26dPfqaZMGkLzDUzN/bDQ+yn9zIgxPi
 ExUhNj86ATb9ZlWPfT4sR3H1jQRxm5qDQQ1oqF7iq5RQvmdgEQ5rmXx9vNubeJzfmes0
 7T2QrjUkLjpOb4iyfhx+3M+2WzlMgnNJH9L0QPvfMfvQuu8+RW0buOrpQeJYcVT5+bDW
 qFUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796372659; x=1796977459;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=daG7wWeDRVNi2Z4Jn1lk+bmuQle95p/gfh5vZc8Tj9Q=;
 b=cgypS88AEAZWeQAGP5vlgzHFGXJbyzqazROWktJLlcjMZm7VTPAq1r7CK4iI21XpBE
 S5LWOgvgiVvJqfZQRrv0AOuUeUOW57x0WPSQYEOenIKk5N2LSRkQ3LQqK35bfflnWZnc
 bXdoAsTU+5pAmqYzxIArnq3KDamE1wSCm6eMNyoLY5VLdOSwwj4WUrfDfa/lCmhPgcSi
 G2FhivyVJDfUqw6yReY79fR6o2JRimoKfxAYFDAJCogv86hHIplGTdPJggG4TLFMTphT
 jIcmGdTJ06GP+9rLIhwhtJnWRpBA9RbPBN7vWG06ZY7wAuzkQ/RY+Gi5P7q/4qjXdXDs
 wzCQ==
X-Forwarded-Encrypted: i=1;
 AL+hErF2txaNDpINdSshcvtpWOEz5ijWjdIIvjl1o3EfW0JTub63ipK/Q9PTyNrPDrbGo9wBU17YX4RbzieR@nongnu.org
X-Gm-Message-State: APuU4Z8ObSyyX+fIewl2irB/0K0nsrOJjnJYiqS7uRJLd5iLDqiFZ4aQ
 0U7XnB10hoKWzzG8vhVQadyqBx5ArewHU9aCJzkAwzvGnsP7Edym+gkJ1Qwajd/zMyhIRwwZ0wo
 eHS74r+XoT7AeuBIUILi2z91HPWU7DlUoCQSYmbnO0W+pPwupjkNeI37X
X-Gm-Gg: AZFdTZc+3b/5gZ9c6fc9bCMMZFB/b9w7NVCHkKzsXDje2jyiZaohDlH0i/O73+XFLaZ
 ltAfXkKBPRTKyy6RaM1Z1zSzznF7RJpKOZpynnDj2hebYm7/NR7hdRmFca+KldnbIjSNy7srh3B
 mLjRqXYc79/d4Yv/mUDlIxto09bibl8QZ8UZJYr+KS1pm+XqDCxUHo4zvr2e/2hNj+pEhbA+a6a
 CbtzwYEP59jVU9e3dDX6EG5LUXVIAOu1kNCjo2F1Qlu1oOLhVKm5QyP88RTxKWL0VII37L+sc+z
 dh7HVeii76y/zoGOPTuJt8KXt4GoHGd6c96hPaMpg7fYfzdz9eqqGH54vraOILPF0mxRKtiTBPi
 hNgMbbmkxF8A6FM0oOTvrG3ApbLGnFv/S9jbXD4nHKlDFszYtJLiwhDx104HKqCGmYNLVON+g9g
 bkOe0c/fu+DFKgZWU=
X-Received: by 2002:adf:e009:0:10b0:4aa:5396:a792 with SMTP id
 ffacd0b85a97d-4d1e974de7fmr1640289f8f.23.1796372659389; 
 Fri, 04 Dec 2026 00:24:19 -0800 (PST)
X-Received: by 2002:adf:e009:0:10b0:4aa:5396:a792 with SMTP id
 ffacd0b85a97d-4d1e974de7fmr1640253f8f.23.1796372658993; 
 Fri, 04 Dec 2026 00:24:18 -0800 (PST)
Received: from ?IPV6:2a01:e0a:f0e:9070:af16:8320:54ea:4bc9?
 ([2a01:e0a:f0e:9070:af16:8320:54ea:4bc9])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d174d08a6fsm3984228f8f.56.2026.12.04.00.24.17
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 04 Dec 2026 00:24:18 -0800 (PST)
Message-ID: <ef51c6c9-c272-4b4b-a95e-1d3752c69221@redhat.com>
Date: Fri, 4 Dec 2026 09:24:17 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v6 07/35] hw/arm/smmuv3: Reject Secure STEs with stage-2
 enabled
To: Mostafa Saleh <smostafa@google.com>, Tao Tang <tangtao1634@phytium.com.cn>
Cc: Peter Maydell <peter.maydell@linaro.org>,
 Eric Auger <eric.auger@redhat.com>,
 =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 qemu-devel@nongnu.org, qemu-arm@nongnu.org,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Chao Liu <chao.liu@processmission.com>, Chen Baozi
 <chenbaozi@phytium.com.cn>, Jim MacArthur <jim.macarthur@linaro.org>
References: <20261114154623.3599750-1-tangtao1634@phytium.com.cn>
 <20261114161615.3642821-1-tangtao1634@phytium.com.cn>
 <axGPK7k0eDAIRkoz@google.com>
Content-Language: en-US
From: Eric Auger <eauger@redhat.com>
In-Reply-To: <axGPK7k0eDAIRkoz@google.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=170.10.133.124; envelope-from=eauger@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -29
X-Spam_score: -3.0
X-Spam_bar: ---
X-Spam_report: (-3.0 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.24,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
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
X-Spam-Status: No, score=-17.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/3/26 4:47 PM, Mostafa Saleh wrote:
> On Sun, Nov 15, 2026 at 12:16:15AM +0800, Tao Tang wrote:
>> Pass sec_sid into decode_ste() and treat a Secure STE that enables stage-2
>> translation as an illegal STE.
>>
>> The current model does not implement Secure stage-2 translation, so reject
>> Secure STE configurations that enable stage 2 and report BAD_STE. This
>> restriction can be relaxed when SEL2 and Secure stage-2 support are
>> implemented.
>>
>> Signed-off-by: Tao Tang <tangtao1634@phytium.com.cn>
>> Reviewed-by: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
>> ---
>>  hw/arm/smmuv3.c | 9 +++++++--
>>  1 file changed, 7 insertions(+), 2 deletions(-)
>>
>> diff --git a/hw/arm/smmuv3.c b/hw/arm/smmuv3.c
>> index 06684f07242..a5210d845a3 100644
>> --- a/hw/arm/smmuv3.c
>> +++ b/hw/arm/smmuv3.c
>> @@ -596,7 +596,7 @@ static void decode_ste_config(SMMUTransCfg *cfg, uint32_t config)
>>  
>>  /* Returns < 0 in case of invalid STE, 0 otherwise */
>>  static int decode_ste(SMMUv3State *s, SMMUTransCfg *cfg,
>> -                      STE *ste, SMMUEventInfo *event)
>> +                      STE *ste, SMMUEventInfo *event, SMMUSecSID sec_sid)
>>  {
>>      uint32_t config;
>>      /* OAS field only presents on NS-IDR5 so we use hardcoded SMMU_SEC_SID_NS */
>> @@ -650,6 +650,11 @@ static int decode_ste(SMMUv3State *s, SMMUTransCfg *cfg,
>>          if (ret) {
>>              goto bad_ste;
>>          }
>> +
>> +        /* The model does not support Secure stage-2 translation. */
>> +        if (sec_sid == SMMU_SEC_SID_S) {
> Should that use the new function added in the last patch
> smmu_sec_sid_is_secure()?
> There are few of those and (sec_sid != SMMU_SEC_SID_NS) in the series
> so probably worth converting.
agreed.

With that taken into account
Reviewed-by: Eric Auger <eric.auger@redhat.com>

Eric> 
> Otherwise,
> Reviewed-by: Mostafa Saleh <smostafa@google.com>
> 
> Thanks,
> Mostafa


