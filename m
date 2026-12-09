Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B642D606A699
	for <qemu-devel@archiver.kernel.org>; Wed,  9 Dec 2026 10:21:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=POAsx8OS;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=juY6SrSV
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbEmR-0005V9-Lg; Wed, 09 Dec 2026 05:20:11 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eauger@redhat.com>) id 1xbEmO-0005Uj-Rx
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 05:20:09 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eauger@redhat.com>) id 1xbEmI-0007EK-Ug
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 05:20:08 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796811594;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=1ouTYSvZVnO7IKNJMx4b0JsX/VitaB2AQHSe4XvWqQM=;
 b=POAsx8OSC3NwCcXLC0+Ypw0/8pflIagMMnxPCKZBvtB+u43zP4IZ7qifX0BJOGqALH9U8o
 lDbkt2vBiXfrjJL2+falTo5yRluss6ExH3itDIg0k3Q6v/7ZK73YERPGoQm+nFX9RqKi0u
 sgw7YNJtmXS2G44z8Pb9VDklV/D45Nc=
Received: from mail-wr1-f72.google.com (mail-wr1-f72.google.com
 [209.85.221.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-458-yRo698CnMnSwQnkIiPWggQ-1; Wed, 9 Dec 2026 10:19:52 +0000
X-MC-Unique: yRo698CnMnSwQnkIiPWggQ-1
X-Mimecast-MFC-AGG-ID: yRo698CnMnSwQnkIiPWggQ_1796811591
Received: by mail-wr1-f72.google.com with SMTP id
 ffacd0b85a97d-4915ba023d4so556718f8f.0
 for <qemu-devel@nongnu.org>; Wed, 09 Dec 2026 02:19:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1796811591; x=1797416391; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=1ouTYSvZVnO7IKNJMx4b0JsX/VitaB2AQHSe4XvWqQM=;
 b=juY6SrSV03nnIfmxM0Mirh538z8wTG3KSegUgU0yq3fHcXQEWpNvWcHd4QWFwkRkBw
 DJr1517KpUu+o+VIA38RJPPeC389P2zeEJhF49cua84tIzaykiB63/B/b0Ymlyxc4xws
 QgtvezLMQhDVa18uN/eI8bm1lytsev8g0uqoZa6u/xwdDWnYxJoztXOvMWUgLY4+uwxm
 Z6z7MkRXGUXf12sw5myqKNVUY44/3X7datG5OI9jqIGQwdL5TDWjT2xdoRguoI84ktTE
 l3MUq2MmIJ2IxX7COxBBXHivx63HsfxAquxa0whr+mIyVsFkShxWQG88fxh/oLNwKq4Q
 ZEVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796811591; x=1797416391;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=1ouTYSvZVnO7IKNJMx4b0JsX/VitaB2AQHSe4XvWqQM=;
 b=B7Wr6IyvZmEZO4bzjsIcX+1puylRAWhtigHPywj9sxHMoOrSbKCdHLYsK46Hr5WtuU
 kvWPdBistCJiXtpXbqLUsHRC+jtCTVxOUgbEj17aPNkzU/WNvhM8rEAtRj3h6d6bjqxH
 oQJN9HnPXrUgaAn3xMkRIMlKwY8FxZo67jRDzKdxUB/BdtAdBlnOT2e587jY6Bm8CPwV
 I1OFYrxK77CdpAcBvA/mQugZ1fR+rRXXw7SO5mFFslRnqLn4BXSZyHxglqO17MzW0ZuX
 NaQNUUuhRu3pW3bNM5IKoRlmJFk+lUkNVwJUkzoU7MoNS0GMX7O4GbuY4lLME6NZevCk
 usrA==
X-Forwarded-Encrypted: i=1;
 AL+hErEr1z95dkNT9utvcDD+cZ+Fg0PFbOTQeSndxT77R5Ypn1IvwsF8yT+7X5gaKlFv/6ks9fxx2JDDQrlA@nongnu.org
X-Gm-Message-State: AB4q+uESmpTD4a5K5qx6IpskxJOjYcCqY1b5BxIzXA+j6H/ENOStuA7J
 V1sxyU821PUURCJM/UhljBJkx+Zl76qrjYPsJj4hH/pbYgUt7zNf4jde7dqn65ECu+/Oz0cRDvB
 12XIH+5fMMFH9NiMFOI7PIwCNzQ77/1PElvvjrZ8KsUyv9YatUQovdiRG
X-Gm-Gg: AZFdTZdildcBggos6VDWAnHrfpfiNi+F0AfjSrPoy15PzMgZvlg4Wt/WGEJFO1b7aUV
 lz1un6cMqIBRZ+au7bvfDSEDVVXVl8silP2rOlAJVsfnnVJjGg9udgklIEz3wd8Jj3VIhlp+/hA
 RDCycqBMw8HQoLB06UsxfXv35wI2nQgvXStXMPDM0So/3CYowb1cU8s/D2aTVZ3T8KIkGmaQk9O
 jktppx/sDXX0OSnpHUD/tMPvNv6PXgYh7EqxIGrJCSuJjQn2uN/sD9wWep4UMh15AgvyAtY3jXL
 hcot40g+FVqofYqqJ5jbfvHJnbr8Ot17Gp9Nj3AujuL2SVI3Rmui2xl50/D/diS8xAFyfvEQZ/Q
 mmoBqq8D0GGfEOYftErMs5dUU5Zhxi786ch4WUia49Yu6p7NXHahQ64zGNFi3BH1kgD692O3tIs
 UAPTNzpHuL3FfiTlc=
X-Received: by 2002:adf:fe4e:0:b0:4a8:5a5b:3b7d with SMTP id
 ffacd0b85a97d-4e04b4a3284mr3252751f8f.56.1796811591118; 
 Wed, 09 Dec 2026 02:19:51 -0800 (PST)
X-Received: by 2002:adf:fe4e:0:b0:4a8:5a5b:3b7d with SMTP id
 ffacd0b85a97d-4e04b4a3284mr3252694f8f.56.1796811590349; 
 Wed, 09 Dec 2026 02:19:50 -0800 (PST)
Received: from ?IPV6:2a01:e0a:f0e:9070:af16:8320:54ea:4bc9?
 ([2a01:e0a:f0e:9070:af16:8320:54ea:4bc9])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e0290061b6sm5128140f8f.34.2026.12.09.02.19.49
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 09 Dec 2026 02:19:49 -0800 (PST)
Message-ID: <7a769585-8e03-4272-8806-a9f6eb1a875c@redhat.com>
Date: Wed, 9 Dec 2026 11:19:48 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v6 29/35] hw/arm/smmuv3: Harden security checks in MMIO
 handlers
To: Mostafa Saleh <smostafa@google.com>, Tao Tang <tangtao1634@phytium.com.cn>
Cc: Peter Maydell <peter.maydell@linaro.org>,
 Eric Auger <eric.auger@redhat.com>,
 =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 qemu-devel@nongnu.org, qemu-arm@nongnu.org,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Chao Liu <chao.liu@processmission.com>, Chen Baozi
 <chenbaozi@phytium.com.cn>, Jim MacArthur <jim.macarthur@linaro.org>
References: <20261114154623.3599750-1-tangtao1634@phytium.com.cn>
 <20261114161949.3648535-1-tangtao1634@phytium.com.cn>
 <axHaVAPfh_Mo94ol@google.com>
Content-Language: en-US
From: Eric Auger <eauger@redhat.com>
In-Reply-To: <axHaVAPfh_Mo94ol@google.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=170.10.133.124; envelope-from=eauger@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -35
X-Spam_score: -3.6
X-Spam_bar: ---
X-Spam_report: (-3.6 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.838,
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
X-Spam-Status: No, score=-18.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/3/26 10:08 PM, Mostafa Saleh wrote:
> On Sun, Nov 15, 2026 at 12:19:49AM +0800, Tao Tang wrote:
>> This patch hardens the security validation within the main MMIO
>> dispatcher functions (smmu_read_mmio and smmu_write_mmio).
>>
>> First, accesses to the Secure register space are gated by whether
>> SECURE_IMPL is enabled. When it is disabled, all SMMU_S_* registers are
>> read-as-zero and write-ignored.
>>
>> Second, the check for the input stream's security is made more robust.
>> It now validates not only the legacy MemTxAttrs.secure bit, but also
>> the .space field. This improves compatibility with Arm security space
>> handling.
>>
> 
> I feel like this should be squashed with patch 26, but no strong
> opinion.
> 
>> Signed-off-by: Tao Tang <tangtao1634@phytium.com.cn>
>> Reviewed-by: Pierrick Bouvier <pierrick.bouvier@linaro.org>
>> Reviewed-by: Jim MacArthur <jim.macarthur@linaro.org>
>> ---
>>  hw/arm/smmuv3.c | 48 ++++++++++++++++++++++++++++++++++++++++++++++++
>>  1 file changed, 48 insertions(+)
>>
>> diff --git a/hw/arm/smmuv3.c b/hw/arm/smmuv3.c
>> index 5c3d8b4bd98..0c367dc5221 100644
>> --- a/hw/arm/smmuv3.c
>> +++ b/hw/arm/smmuv3.c
>> @@ -1455,6 +1455,12 @@ static bool smmu_strtab_base_writable(SMMUv3State *s, SMMUSecSID sec_sid)
>>      return !smmu_enabled(s, sec_sid);
>>  }
>>  
>> +/* Check if the SMMU hardware itself implements Secure state features */
>> +static inline bool smmu_hw_secure_implemented(SMMUv3State *s)
>> +{
>> +    return FIELD_EX32(s->bank[SMMU_SEC_SID_S].idr[1], S_IDR1, SECURE_IMPL);
>> +}
>> +
>>  static int smmuv3_cmdq_consume(SMMUv3State *s, Error **errp, SMMUSecSID sec_sid)
>>  {
>>      SMMUState *bs = ARM_SMMU(s);
>> @@ -1771,6 +1777,37 @@ static int smmuv3_cmdq_consume(SMMUv3State *s, Error **errp, SMMUSecSID sec_sid)
>>      return 0;
>>  }
>>  
>> +/*
>> + * Helper function for Secure register access validation.
>> + *
>> + * Follow S_IDR1.SECURE_IMPL accessibility rules for SMMU_S_*:
>> + *  - SECURE_IMPL == 0: Secure state is not implemented; SMMU_S_* are RAZ/WI to
>> + *    all accesses.
>> + *  - SECURE_IMPL == 1: Non-secure accesses to SMMU_S_* are RAZ/WI.
>> + */
>> +static bool smmu_check_secure_access(SMMUv3State *s, MemTxAttrs attrs,
>> +  
                                   hwaddr offset, bool is_read)

I would renamed to something is smmu_is_secure_reg_res0()

>> +{
>> +    /* Check if the access is Secure */
>> +    if (!(attrs.space == ARMSS_Secure ||
> ARMSS_Secure is 0 and MEMTXATTRS_UNSPECIFIED has all fields zero except
> "unspecified", can we check for "unspecified" also or drop the
> ARMSS_Secure check?

isn't it weird to have MEMTXATTRS_UNSPECIFIED with space ==  ARMSS_Secure by the way?

> 
> Thanks,
> Mostafa
> 
>> +          attrs.secure == 1)) {
>> +        qemu_log_mask(LOG_GUEST_ERROR,
>> +            "%s: Non-secure %s at offset 0x%" PRIx64 "\n",
>> +            __func__, is_read ? "read" : "write", offset);
>> +        return false;
>> +    }
>> +
>> +    /* Check if the Secure state is implemented. */
>> +    if (!smmu_hw_secure_implemented(s)) {
>> +        qemu_log_mask(LOG_GUEST_ERROR,
>> +            "%s: Secure %s at offset 0x%" PRIx64
>> +            ": Secure state is not implemented\n",
>> +            __func__, is_read ? "read" : "write", offset);
>> +        return false;
>> +    }
>> +    return true;
>> +}
>> +
>>  static bool smmuv3_reg_is_raz_wi(hwaddr offset, SMMUSecSID reg_sec_sid)
>>  {
>>      switch (offset) {
>> @@ -2065,6 +2102,11 @@ static MemTxResult smmu_write_mmio(void *opaque, hwaddr offset, uint64_t data,
>>       * translate the Secure window to its bank-local register offsets.
>>       */
>>      if (offset >= SMMU_SECURE_REG_START) {
>> +        if (!smmu_check_secure_access(s, attrs, offset, false)) {
>> +            trace_smmuv3_write_mmio(offset, data, size, MEMTX_OK);
>> +            /* WI */
>> +            return MEMTX_OK;
>> +        }
>>          reg_sec_sid = SMMU_SEC_SID_S;
>>          offset -= SMMU_SECURE_REG_START;
>>      }
>> @@ -2244,6 +2286,12 @@ static MemTxResult smmu_read_mmio(void *opaque, hwaddr offset, uint64_t *data,
>>      /* CONSTRAINED UNPREDICTABLE choice to have page0/1 be exact aliases */
>>      offset &= ~0x10000;
>>      if (offset >= SMMU_SECURE_REG_START) {
>> +        if (!smmu_check_secure_access(s, attrs, offset, true)) {
>> +            /* RAZ */
>> +            *data = 0;
>> +            trace_smmuv3_read_mmio(offset, *data, size, MEMTX_OK);
>> +            return MEMTX_OK;
>> +        }
>>          reg_sec_sid = SMMU_SEC_SID_S;
>>          offset -= SMMU_SECURE_REG_START;
>>      }
>> -- 
>> 2.34.1
>>
> 

Thanks

Eric

