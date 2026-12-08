Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F8EA606A338
	for <qemu-devel@archiver.kernel.org>; Tue,  8 Dec 2026 17:19:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=LA4Tk4YS;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=E42cy8d6
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xaypm-0004X6-4N; Tue, 08 Dec 2026 12:18:35 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eauger@redhat.com>) id 1xaypa-0004WR-1W
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 12:18:24 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eauger@redhat.com>) id 1xaypW-0008KD-Nd
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 12:18:20 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796750297;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=T0hzILD87+vRq/FYWJ/0RTV8RnsN3NeDnx3UgcVDlzI=;
 b=LA4Tk4YSGXbg4BfylrCAXH2bm6IYIqYZv0upQ435D6Bzma0H7T1W4A0TjMtTzEX+hyX0Bq
 eEtBUCbzhGi0LHmu6QNfs4XvhqficKw5zvDkG9wWX7gVYncTeIhjG5QRpgjr9N+3JoYDQY
 YxOoGhZH1Zch8oSfe3bEJAGE175In3E=
Received: from mail-wr1-f70.google.com (mail-wr1-f70.google.com
 [209.85.221.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-497-QnRxsHmxNLGVRukCmBkjuw-1; Tue, 8 Dec 2026 17:18:15 +0000
X-MC-Unique: QnRxsHmxNLGVRukCmBkjuw-1
X-Mimecast-MFC-AGG-ID: QnRxsHmxNLGVRukCmBkjuw_1796750294
Received: by mail-wr1-f70.google.com with SMTP id
 ffacd0b85a97d-49d70f45b22so47541f8f.2
 for <qemu-devel@nongnu.org>; Tue, 08 Dec 2026 09:18:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1796750294; x=1797355094; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=T0hzILD87+vRq/FYWJ/0RTV8RnsN3NeDnx3UgcVDlzI=;
 b=E42cy8d6L0iyXAuBqzMCcfG4t1Hw/TCWU1Z+3xWCPQGG/iDwX2sE9XhRFBXVYOXibZ
 3lHoRbKo48lsFCIMtnzQwzI7p1H9cVCgbpcAfd1e28LFWsr91yC/R/XRK3gYyLEyJS+1
 PQ+COZeVIJsgv7CNTI/tMMp7ww7pfkafBHk7GPQxbsov4r5L0geJvpVsFkLYh51prouJ
 H6tNwZFf2jEsfQJuZFmdktsqP3aoV3eVC21OH56jjGYdwOYcgEFk/FuV9B2FB0O/RCBl
 EUKyiRSBJQUAn71cqCKkPJIkmPgfcoYVvnJL7R8z6TM8mPkC9tVN3jaRxYpQBcf6CcdE
 /MvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796750294; x=1797355094;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=T0hzILD87+vRq/FYWJ/0RTV8RnsN3NeDnx3UgcVDlzI=;
 b=2Ji52OTK2n5BcyyoOrI1NYJPMjOr1UL8AaitSHPQBzcakVgtN1Pv3vvmVX/IgsgO82
 AKWx1pSAarij56r72aVTiCbspLzIfMplVI6jbvVhU55VCmrYrYV0vZ1E0GzjGXOAfo+L
 sqUMZ/ysRcfm6E2JLtjS19sMDqrGX8HWbkRj67zopomR2sg9hwcfZx6cKxm0UbtKff9h
 2lUFvH4FfHWoWdZ4NzEm3ICirDXXeyKyfxqzP1q3kZPYLDSGKu3/bC24BgvH0mhxpfE1
 l+Z8uPEo+rFxHqO/NODzVCSP5Z3jGhYDIr+n4MPSNhQZMjBjpqFp4rJEaWSwLDwOnGjp
 fR1g==
X-Forwarded-Encrypted: i=1;
 AL+hErEfxkIpoeV6KkAnCJW3CxRtNkvkeIUqubK11S5h7dOuJXoFlQLqhJ54KQXfQ5IrtvH2rBrf1R8JITFE@nongnu.org
X-Gm-Message-State: APuU4Z/Joe13suAUdd8MfoYsAwWMssqpawIMyMN4hKo5FaSubbj/XTbd
 2dFkkFqpzId/it+YCvGNRoAChXYSzK8XS/nDs6tMAEUQABZJPf/2Ho61sA7vUsp37280wWNFtdr
 DwKcLyDxQxc8dD83a/l/X87BnIYljQf8uU8AYia31Xj7q6XBIueN1bZCn
X-Gm-Gg: AZFdTZe5H3Aq6xA4JOPFI2kcRh3yeOYiFoWbhEYC27igz1yi+4Zz0acwps3aWadvF52
 fv9Pv9wvEd23W2UV/SEthqk0A8VAp87ei1XmKiiI7hCt6Xpa9whQ/SolBiBAz8FH2ka79IuA1eU
 2ywM8MYbQlzqV5QdLvuUHNINIiCEW/B2H3AcJHSGb8F0NvLlyurqETE0qYUqFe8JzPAWqEu17Ao
 BjxgWoQptsEV6bWnLbEp8z2RlfMftxQxqWf0JVU9z0fjoTqvMbYvUcCUkdUHrki/yQ17L+HSbPb
 Hox8CYrLCOs3lmPYMTnr1R83sMsxZL0eU31UdWwTw3W2FdsmRy98Q115YQlvQl4uRqerDsgrU2w
 H77VEDvSTEVQlMBfd0QCenToJVO3E/E1jkUhuivoVKksL4094XpfGjYwQ9OnNuPJEhArvLPC1bY
 N7M3XJfxz3vuF/8Mk=
X-Received: by 2002:a05:600c:630a:b0:4a2:133:45e1 with SMTP id
 5b1f17b1804b1-4bbeb8b91d1mr294225415e9.24.1796750294017; 
 Tue, 08 Dec 2026 09:18:14 -0800 (PST)
X-Received: by 2002:a05:600c:630a:b0:4a2:133:45e1 with SMTP id
 5b1f17b1804b1-4bbeb8b91d1mr294224865e9.24.1796750293622; 
 Tue, 08 Dec 2026 09:18:13 -0800 (PST)
Received: from ?IPV6:2a01:e0a:f0e:9070:af16:8320:54ea:4bc9?
 ([2a01:e0a:f0e:9070:af16:8320:54ea:4bc9])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc06c3b1easm95130925e9.10.2026.12.08.09.18.12
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 08 Dec 2026 09:18:13 -0800 (PST)
Message-ID: <a34bd8b6-d8c0-46e6-a39a-3dcfb5b5c0d1@redhat.com>
Date: Tue, 8 Dec 2026 18:18:12 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v6 23/35] hw/arm/smmuv3: Guard stream table register writes
To: Mostafa Saleh <smostafa@google.com>, Tao Tang <tangtao1634@phytium.com.cn>
Cc: Peter Maydell <peter.maydell@linaro.org>,
 Eric Auger <eric.auger@redhat.com>,
 =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 qemu-devel@nongnu.org, qemu-arm@nongnu.org,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Chao Liu <chao.liu@processmission.com>, Chen Baozi
 <chenbaozi@phytium.com.cn>, Jim MacArthur <jim.macarthur@linaro.org>
References: <20261114154623.3599750-1-tangtao1634@phytium.com.cn>
 <20261114161930.3647973-1-tangtao1634@phytium.com.cn>
 <axHMiqD3cE-bAFf7@google.com>
Content-Language: en-US
From: Eric Auger <eauger@redhat.com>
In-Reply-To: <axHMiqD3cE-bAFf7@google.com>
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



On 12/3/26 9:09 PM, Mostafa Saleh wrote:
> On Sun, Nov 15, 2026 at 12:19:30AM +0800, Tao Tang wrote:
>> STRTAB_BASE and STRTAB_BASE_CFG can currently be modified while the SMMU
>> is enabled. Ignore their writes until SMMUEN is clear. The model updates
>> CR0ACK synchronously with CR0, so no separate transition check is needed.
> 
> According to the spec,
> In SMMUv3.1 and earlier, a write while SMMU_CR0.SMMUEN == 1 is CONSTRAINED UNPREDICTABLE and
> has one of the following behaviors:
> - The register takes on any value, which might cause STEs to be fetched from an UNPREDICTABLE address.
> - The write is ignored.
> - A read following such a write will return an UNKNOWN value.
> 
> So the current behaviour is OK also.
> 
> I am fine with that change but I think it should be sent separately as
> this series is already too large, and same for the next 2 patches, so
> it may be sent a long the previous ones also a fixes.
+1
Also highlight you implement SMMUv3.2 onwards mandated behavior which is not strictly mandated in currently advertised 3.1 version.
> 
>>
>> Mask reserved bits in STRTAB_BASE for both 64-bit writes and writes to
>> its 32-bit halves. Shift the mask when handling the high half.
>>
>> Fixes: fae4be38b35d ("hw/arm/smmuv3: Implement MMIO write operations")
so this is not strictly needed>> Signed-off-by: Tao Tang <tangtao1634@phytium.com.cn>
>> Reviewed-by: Pierrick Bouvier <pierrick.bouvier@linaro.org>
>> ---
>>  hw/arm/smmuv3.c | 35 ++++++++++++++++++++++++++++++++++-
>>  1 file changed, 34 insertions(+), 1 deletion(-)
>>
>> diff --git a/hw/arm/smmuv3.c b/hw/arm/smmuv3.c
>> index bd680375b1b..127be4ac8e9 100644
>> --- a/hw/arm/smmuv3.c
>> +++ b/hw/arm/smmuv3.c
>> @@ -1421,6 +1421,12 @@ smmu_cmdq_stage2_supported(SMMUv3State *s, SMMUSecSID sec_sid)
>>      return true;
>>  }
>>  
>> +/* Check if STRTAB_BASE register is writable */
>> +static bool smmu_strtab_base_writable(SMMUv3State *s, SMMUSecSID sec_sid)
>> +{
>> +    return !smmu_enabled(s, sec_sid);
>> +}
> 
> 
> This condition never changes, you can just inline it.
I would rather directly use !smmu_enabled() directly in the MMIO handlers.
> 
> Thanks,
> Mostafa
> 
>> +
>>  static int smmuv3_cmdq_consume(SMMUv3State *s, Error **errp, SMMUSecSID sec_sid)
>>  {
>>      SMMUState *bs = ARM_SMMU(s);
>> @@ -1746,7 +1752,14 @@ static MemTxResult smmu_writell(SMMUv3State *s, hwaddr offset,
>>      case A_GERROR_IRQ_CFG0:
>>          return MEMTX_OK;
>>      case A_STRTAB_BASE:
>> -        bank->strtab_base = data;
>> +        if (!smmu_strtab_base_writable(s, reg_sec_sid)) {
>> +            qemu_log_mask(LOG_GUEST_ERROR,
>> +                          "STRTAB_BASE write ignored: register is RO\n");
>> +            return MEMTX_OK;
>> +        }
>> +
>> +        /* Clear reserved bits according to spec */
>> +        bank->strtab_base = data & SMMU_STRTAB_BASE_RESERVED;
>>          return MEMTX_OK;
>>      case A_CMDQ_BASE:
>>          bank->cmdq.base = data;
>> @@ -1830,12 +1843,32 @@ static MemTxResult smmu_writel(SMMUv3State *s, hwaddr offset,
>>          }
>>          break;
>>      case A_STRTAB_BASE: /* 64b */
>> +        if (!smmu_strtab_base_writable(s, reg_sec_sid)) {
>> +            qemu_log_mask(LOG_GUEST_ERROR,
>> +                          "STRTAB_BASE write ignored: register is RO\n");
>> +            return MEMTX_OK;
>> +        }
>> +
>> +        data &= SMMU_STRTAB_BASE_RESERVED;
>>          bank->strtab_base = deposit64(bank->strtab_base, 0, 32, data);
>>          break;
>>      case A_STRTAB_BASE + 4:
>> +        if (!smmu_strtab_base_writable(s, reg_sec_sid)) {
>> +            qemu_log_mask(LOG_GUEST_ERROR,
>> +                          "STRTAB_BASE + 4 write ignored: register is RO\n");
>> +            return MEMTX_OK;
>> +        }
>> +
>> +        data &= SMMU_STRTAB_BASE_RESERVED >> 32;
>>          bank->strtab_base = deposit64(bank->strtab_base, 32, 32, data);
>>          break;
>>      case A_STRTAB_BASE_CFG:
>> +        if (!smmu_strtab_base_writable(s, reg_sec_sid)) {
>> +            qemu_log_mask(LOG_GUEST_ERROR,
>> +                          "STRTAB_BASE_CFG write ignored: register is RO\n");
>> +            return MEMTX_OK;
>> +        }
>> +
>>          bank->strtab_base_cfg = data;
>>          if (FIELD_EX32(data, STRTAB_BASE_CFG, FMT) == 1) {
>>              bank->sid_split = FIELD_EX32(data, STRTAB_BASE_CFG, SPLIT);
>> -- 
>> 2.34.1
>>
> 
with this taken into account

Reviewed-by: Eric Auger <eric.auger@redhat.com>

Eric




