Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 507A0606A31A
	for <qemu-devel@archiver.kernel.org>; Sat, 12 Dec 2026 14:50:42 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xcOQ8-0005xv-8z; Sat, 12 Dec 2026 09:49:57 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <tangtao1634@phytium.com.cn>)
 id 1xcOPq-0005wv-7F; Sat, 12 Dec 2026 09:49:39 -0500
Received: from zg8tmtyylji0my4xnjqumte4.icoremail.net ([162.243.164.118])
 by eggs.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <tangtao1634@phytium.com.cn>)
 id 1xcOPi-0000bA-39; Sat, 12 Dec 2026 09:49:36 -0500
Received: from prodtpl.icoremail.net (unknown [10.12.1.20])
 by hzbj-icmmx-6 (Coremail) with UTF8SMTP id AQAAfwDX3lrxXh1rSD5gAg--.25740S2; 
 Sat, 12 Dec 2026 22:49:21 +0800 (CST)
Received: from [IPV6:240e:b81:70c:5901:84b3:4b66:d2cb:bb99] (unknown
 [240e:b81:70c:5901:84b3:4b66:d2cb:bb99])
 by mail (Coremail) with SMTP id AQAAf8DwBXTpXh1rBB8IAQ--.58666S2;
 Sat, 12 Dec 2026 22:49:13 +0800 (CST)
Message-ID: <0624517d-500f-4caf-98ea-920e410b1b52@phytium.com.cn>
Date: Sat, 12 Dec 2026 22:49:12 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v6 29/35] hw/arm/smmuv3: Harden security checks in MMIO
 handlers
To: Mostafa Saleh <smostafa@google.com>, Eric Auger <eauger@redhat.com>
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
 <7a769585-8e03-4272-8806-a9f6eb1a875c@redhat.com>
 <axk3DBuy8LyKy107@google.com>
From: Tao Tang <tangtao1634@phytium.com.cn>
In-Reply-To: <axk3DBuy8LyKy107@google.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: AQAAf8DwBXTpXh1rBB8IAQ--.58666S2
X-CM-SenderInfo: pwdqw3tdrrljuu6sx5pwlxzhxfrphubq/1tbiAQAGBWsa-c4HhwAKsK
Authentication-Results: hzbj-icmmx-6; spf=neutral smtp.mail=tangtao163
 4@phytium.com.cn;
X-Coremail-Antispam: 1Uk129KBjvJXoW3XF43XrW8tr1xWF43Ar4rAFb_yoWxXryDpr
 W8G3WYqFWDGF13G3ySqw1DC3Z3t3y8Gr13Wrn3Kw1UuayDtrnrXr1UArWY9rn7XryUAa1I
 qr47ArWfuryYy3DanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUj1kv1TuYvTs0mT0YCTnIWj
 DUYxn0WfASr-VFAU7a7-sFnT9fnUUIcSsGvfJ3UbIYCTnIWIevJa73UjIFyTuYvj4RJUUU
 UUUUU
Received-SPF: pass client-ip=162.243.164.118;
 envelope-from=tangtao1634@phytium.com.cn;
 helo=zg8tmtyylji0my4xnjqumte4.icoremail.net
X-Spam_score_int: -25
X-Spam_score: -2.6
X-Spam_bar: --
X-Spam_report: (-2.6 / 5.0 requ) BAYES_00=-1.9, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-Spam-Status: No, score=-15.5 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Eric, Mostafa,

On 2026/12/9 19:10, Mostafa Saleh wrote:
> On Wed, Dec 09, 2026 at 11:19:48AM +0100, Eric Auger wrote:
>>
>> On 12/3/26 10:08 PM, Mostafa Saleh wrote:
>>> On Sun, Nov 15, 2026 at 12:19:49AM +0800, Tao Tang wrote:
>>>> This patch hardens the security validation within the main MMIO
>>>> dispatcher functions (smmu_read_mmio and smmu_write_mmio).
>>>>
>>>> First, accesses to the Secure register space are gated by whether
>>>> SECURE_IMPL is enabled. When it is disabled, all SMMU_S_* registers are
>>>> read-as-zero and write-ignored.
>>>>
>>>> Second, the check for the input stream's security is made more robust.
>>>> It now validates not only the legacy MemTxAttrs.secure bit, but also
>>>> the .space field. This improves compatibility with Arm security space
>>>> handling.
>>>>
>>> I feel like this should be squashed with patch 26, but no strong
>>> opinion.
>>>
>>>> Signed-off-by: Tao Tang <tangtao1634@phytium.com.cn>
>>>> Reviewed-by: Pierrick Bouvier <pierrick.bouvier@linaro.org>
>>>> Reviewed-by: Jim MacArthur <jim.macarthur@linaro.org>
>>>> ---
>>>>   hw/arm/smmuv3.c | 48 ++++++++++++++++++++++++++++++++++++++++++++++++
>>>>   1 file changed, 48 insertions(+)
>>>>
>>>> diff --git a/hw/arm/smmuv3.c b/hw/arm/smmuv3.c
>>>> index 5c3d8b4bd98..0c367dc5221 100644
>>>> --- a/hw/arm/smmuv3.c
>>>> +++ b/hw/arm/smmuv3.c
>>>> @@ -1455,6 +1455,12 @@ static bool smmu_strtab_base_writable(SMMUv3State *s, SMMUSecSID sec_sid)
>>>>       return !smmu_enabled(s, sec_sid);
>>>>   }
>>>>   
>>>> +/* Check if the SMMU hardware itself implements Secure state features */
>>>> +static inline bool smmu_hw_secure_implemented(SMMUv3State *s)
>>>> +{
>>>> +    return FIELD_EX32(s->bank[SMMU_SEC_SID_S].idr[1], S_IDR1, SECURE_IMPL);
>>>> +}
>>>> +
>>>>   static int smmuv3_cmdq_consume(SMMUv3State *s, Error **errp, SMMUSecSID sec_sid)
>>>>   {
>>>>       SMMUState *bs = ARM_SMMU(s);
>>>> @@ -1771,6 +1777,37 @@ static int smmuv3_cmdq_consume(SMMUv3State *s, Error **errp, SMMUSecSID sec_sid)
>>>>       return 0;
>>>>   }
>>>>   
>>>> +/*
>>>> + * Helper function for Secure register access validation.
>>>> + *
>>>> + * Follow S_IDR1.SECURE_IMPL accessibility rules for SMMU_S_*:
>>>> + *  - SECURE_IMPL == 0: Secure state is not implemented; SMMU_S_* are RAZ/WI to
>>>> + *    all accesses.
>>>> + *  - SECURE_IMPL == 1: Non-secure accesses to SMMU_S_* are RAZ/WI.
>>>> + */
>>>> +static bool smmu_check_secure_access(SMMUv3State *s, MemTxAttrs attrs,
>>>> +
>>                                     hwaddr offset, bool is_read)
>>
>> I would renamed to something is smmu_is_secure_reg_res0()
>>
>>>> +{
>>>> +    /* Check if the access is Secure */
>>>> +    if (!(attrs.space == ARMSS_Secure ||
>>> ARMSS_Secure is 0 and MEMTXATTRS_UNSPECIFIED has all fields zero except
>>> "unspecified", can we check for "unspecified" also or drop the
>>> ARMSS_Secure check?
>> isn't it weird to have MEMTXATTRS_UNSPECIFIED with space ==  ARMSS_Secure by the way?
> By grepping, I see:
> #define MEMTXATTRS_UNSPECIFIED ((MemTxAttrs) { .unspecified = true })
>
> Which would imply: unsigned int space:1 = 0
>
> While:
> typedef enum ARMSecuritySpace {
>      ARMSS_Secure     = 0,
>      [..]
>
> So, MEMTXATTRS_UNSPECIFIED (for ex pci_dma_read/write()) would pass
> this check unless I am missing something.

Indeed, Pierrick pointed out a similar issue in v3 [1]. In 
pci_msi_trigger(), MemTxAttrs is zero-initialized and only requester_id 
is set, leaving attrs.space equal to ARMSS_Secure while 
attrs.unspecified is false. So checking attrs.unspecified alone wouldn't 
be sufficient.

I'll drop the ARMSS_Secure check and introduce the following helper, 
which can also be reused in smmu_attrs_to_index() as Eric suggested in 
patch 31/35.

```

static inline bool smmu_attrs_is_secure(MemTxAttrs attrs)
{
     return !attrs.unspecified && attrs.secure;
}

```

For Secure accesses, the initiator needs to set attrs.secure explicitly. 
This also preserves backward compatibility with legacy initiators that 
only set attrs.secure and are unaware of attrs.space.

For future Realm support, we can use attrs.space to distinguish Realm 
from Non-secure accesses. ARMSS_Realm has a non-zero value, so there is 
no ambiguity with a zero-initialized .space field.
The default value of attrs.secure (0) also happens to be consistent with 
ARMSS_Realm.

[1] 
https://lore.kernel.org/qemu-devel/dbc4d33e-3477-4f39-a745-4fdc0866fc08@linaro.org/

Thanks,
Tao


>
> Thanks,
> Mostafa
>
>>> Thanks,
>>> Mostafa
>>>
>>>> +          attrs.secure == 1)) {
>>>> +        qemu_log_mask(LOG_GUEST_ERROR,
>>>> +            "%s: Non-secure %s at offset 0x%" PRIx64 "\n",
>>>> +            __func__, is_read ? "read" : "write", offset);
>>>> +        return false;
>>>> +    }
>>>> +
>>>> +    /* Check if the Secure state is implemented. */
>>>> +    if (!smmu_hw_secure_implemented(s)) {
>>>> +        qemu_log_mask(LOG_GUEST_ERROR,
>>>> +            "%s: Secure %s at offset 0x%" PRIx64
>>>> +            ": Secure state is not implemented\n",
>>>> +            __func__, is_read ? "read" : "write", offset);
>>>> +        return false;
>>>> +    }
>>>> +    return true;
>>>> +}
>>>> +
>>>>   static bool smmuv3_reg_is_raz_wi(hwaddr offset, SMMUSecSID reg_sec_sid)
>>>>   {
>>>>       switch (offset) {
>>>> @@ -2065,6 +2102,11 @@ static MemTxResult smmu_write_mmio(void *opaque, hwaddr offset, uint64_t data,
>>>>        * translate the Secure window to its bank-local register offsets.
>>>>        */
>>>>       if (offset >= SMMU_SECURE_REG_START) {
>>>> +        if (!smmu_check_secure_access(s, attrs, offset, false)) {
>>>> +            trace_smmuv3_write_mmio(offset, data, size, MEMTX_OK);
>>>> +            /* WI */
>>>> +            return MEMTX_OK;
>>>> +        }
>>>>           reg_sec_sid = SMMU_SEC_SID_S;
>>>>           offset -= SMMU_SECURE_REG_START;
>>>>       }
>>>> @@ -2244,6 +2286,12 @@ static MemTxResult smmu_read_mmio(void *opaque, hwaddr offset, uint64_t *data,
>>>>       /* CONSTRAINED UNPREDICTABLE choice to have page0/1 be exact aliases */
>>>>       offset &= ~0x10000;
>>>>       if (offset >= SMMU_SECURE_REG_START) {
>>>> +        if (!smmu_check_secure_access(s, attrs, offset, true)) {
>>>> +            /* RAZ */
>>>> +            *data = 0;
>>>> +            trace_smmuv3_read_mmio(offset, *data, size, MEMTX_OK);
>>>> +            return MEMTX_OK;
>>>> +        }
>>>>           reg_sec_sid = SMMU_SEC_SID_S;
>>>>           offset -= SMMU_SECURE_REG_START;
>>>>       }
>>>> -- 
>>>> 2.34.1
>>>>
>> Thanks
>>
>> Eric


