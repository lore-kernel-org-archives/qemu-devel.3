Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A93D8606A31D
	for <qemu-devel@archiver.kernel.org>; Mon, 14 Dec 2026 10:07:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=DiE/H7uQ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xd2xi-0007kV-5S; Mon, 14 Dec 2026 05:07:18 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <freude@linux.ibm.com>)
 id 1xd2xK-0007ha-Ad; Mon, 14 Dec 2026 05:06:59 -0500
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <freude@linux.ibm.com>)
 id 1xd2xE-0002H7-3c; Mon, 14 Dec 2026 05:06:51 -0500
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BE7VMSV903847; Mon, 14 Dec 2026 10:06:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:reply-to:subject:to; s=pp1;
 bh=1itfAK7V6R7oJ8ffa/Au9BGZawDpKAtF6SlbAAAehOE=; b=DiE/H7uQJjAL
 n8npLdOrkNDtPV4lPFKHz5WCS7YAbOJGdrznRnjtV/foyLuM41VYguAokNZMcTyN
 VFmk3223HOTHpRORVYq4hbTemvVtJqRQHDAc3ezCfISj9+LqKw/hOkKUwIRFbV70
 wFwsE9DIfpW6egmiy20HmiWX9i76iHfRlqMBP173q1KKJ1iuaF4YS2bBcb3m7GKp
 tdKKqYutq4DmzsROiMW0aMbPMHq0z4/sMla5Z2JtfyT1k/aKEDZYUCg8dV/clD8l
 GgYb8KXkfdCWeV3cbZVoOSKXuV8GO/Gvb224E3g3GvjpJUd/zExkKDZBgsh0vC7y
 1j7ufM/q3Q==
Received: from ppma22.wdc07v.mail.ibm.com
 (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgyfw0k15-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Mon, 14 Dec 2026 10:06:43 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BE7YK1g4031221; Mon, 14 Dec 2026 10:06:42 GMT
Received: from smtprelay07.dal12v.mail.ibm.com ([172.16.1.9])
 by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jhgyvcg9u-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 14 Dec 2026 10:06:42 +0000 (GMT)
Received: from smtpav05.dal12v.mail.ibm.com (smtpav05.dal12v.mail.ibm.com
 [10.241.53.104])
 by smtprelay07.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 6BEA6fqi19661434
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 14 Dec 2026 10:06:41 GMT
Received: from smtpav05.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 945EE58056;
 Mon, 14 Dec 2026 10:06:41 +0000 (GMT)
Received: from smtpav05.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 15E9758052;
 Mon, 14 Dec 2026 10:06:41 +0000 (GMT)
Received: from ltc.linux.ibm.com (unknown [9.5.196.140])
 by smtpav05.dal12v.mail.ibm.com (Postfix) with ESMTP;
 Mon, 14 Dec 2026 10:06:41 +0000 (GMT)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 11:06:40 +0100
From: Harald Freudenberger <freude@linux.ibm.com>
To: Andrew Holden <andy0x48@linux.ibm.com>
Cc: qemu-devel@nongnu.org, iii@linux.ibm.com, qemu-s390x@nongnu.org,
 richard.henderson@linaro.org, david@kernel.org, cohuck@redhat.com,
 farman@linux.ibm.com, mjrosato@linux.ibm.com
Subject: Re: [PATCH v3 1/3] target/s390x: export access_prepare,
 access_memmove, and add memcpy helpers
Mail-Reply-To: freude@linux.ibm.com
In-Reply-To: <20261209150434.1630603-2-andy0x48@linux.ibm.com>
References: <20261209150434.1630603-1-andy0x48@linux.ibm.com>
 <20261209150434.1630603-2-andy0x48@linux.ibm.com>
Message-ID: <6a4975aaeefe2735e56239f20f9fadad@linux.ibm.com>
X-Sender: freude@linux.ibm.com
Content-Type: text/plain; charset=US-ASCII;
 format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Authority-Analysis: v=2.4 cv=Rb4FmFtv c=1 sm=1 tr=0 ts=6b1fbfb3 cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=U7nrCbtTmkRpXpFmAIza:22 a=VnNF1IyMAAAA:8
 a=1UHo_mSTGlIynK5VmY8A:9 a=CjuIK1q_8ugA:10
X-Proofpoint-ORIG-GUID: Wm7mSzA68SENdIuRXU7S6iA4p2tiBt0f
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDAzOSBTYWx0ZWRfXwljlZKsmnWuO
 LisfJMrG7CshmwkiymO0R+i/J0Ow+DoSrD9HIT3Dqml8OgRvmsSfwJzQ7bEJAf3Qc6UuTlyFejP
 dNO2vch24K0l1zPAVPLGb6XjO0L226A=
X-Proofpoint-GUID: Wm7mSzA68SENdIuRXU7S6iA4p2tiBt0f
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDAzOSBTYWx0ZWRfX8P+7k2pgAd35
 XELUZ9GkKXARxQ4alass4XVpLT/xCH+NiMDekb41OK4Scdvdbbh+Mdp6APdeG9yHP19Pp6HL3F2
 STQjPTS1uuk04Vs/2H+ONubt/3M567l2M2/H9dXdTOtKW6cHMs6bFqHcY9lEV/PLopsLzj1Nwuy
 buW06hWl0371/uHJ1+mWZRVo2hdCfqoYP7CleVoppBpKEpdWg1bXMSFUOrpXvGGoT24I3VL+/t3
 pK5eRsCrZonaO5M38gR69TlY89gsN2yah4e9MNhWiCfNm8yTkJ5cYNgXFnibZRWU6se4VaJOr1R
 cPILP949IEqhYNCktdsFdh4bL36gaGEc0nSLmOxlXElc/ON13MosReoMilg8m/V1i+aXoAd+yVu
 qW9N+rn26HCnCL4uAAjbAahUpWyhhe+Im+krzgYhCGSOu6BKWLXAegPw/zZWpRuKcXQ9b7lEfck
 FK7fs5XnAPBjx8CEy7w==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_02,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 impostorscore=0 phishscore=0 clxscore=1015
 priorityscore=1501 malwarescore=0 adultscore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140039
Received-SPF: pass client-ip=148.163.156.1; envelope-from=freude@linux.ibm.com;
 helo=mx0a-001b2d01.pphosted.com
X-Spam_score_int: -26
X-Spam_score: -2.7
X-Spam_bar: --
X-Spam_report: (-2.7 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_MSPIKE_H4=-0.01, RCVD_IN_MSPIKE_WL=-0.01, SPF_HELO_NONE=0.001,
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
Reply-To: freude@linux.ibm.com
Sender: qemu-devel-bounces+qemu-devel=archiver.kernel.org@nongnu.org
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-09 16:04, Andrew Holden wrote:
> The helpers are needed by CPACF AES for a partial completion fix. There
> is no functional change with this modification.
> 
> Also introduce access_memcpy_to_buf() and access_memcpy_from_buf() to
> mem_helper.c. These new functions copy a chunk of memory between guest
> description and a plain host-side buffer. These utilise direct memcpy()
> on the probed host pointer/s, falling back to safe byte-by-byte helpers
> only for non-faulting pages.
> 
> Signed-off-by: Andrew Holden <andy0x48@linux.ibm.com>
> ---
>  target/s390x/s390x-internal.h | 31 ++++++++++++
>  target/s390x/tcg/mem_helper.c | 89 ++++++++++++++++++++++++-----------
>  2 files changed, 93 insertions(+), 27 deletions(-)
> 
> diff --git a/target/s390x/s390x-internal.h 
> b/target/s390x/s390x-internal.h
> index 1dfd4317d2..81a9c993f2 100644
> --- a/target/s390x/s390x-internal.h
> +++ b/target/s390x/s390x-internal.h
> @@ -372,6 +372,37 @@ void ioinst_handle_sal(S390CPU *cpu, uint64_t
> reg1, uintptr_t ra);
> 
> 
>  /* mem_helper.c */
> +
> +/* An access covers at most 4096 bytes and therefore at most two 
> pages. */
> +typedef struct S390Access {
> +    vaddr vaddr1;
> +    vaddr vaddr2;
> +    void *haddr1;
> +    void *haddr2;
> +    uint16_t size1;
> +    uint16_t size2;
> +    /*
> +     * If we can't access the host page directly, we'll have to do I/O 
> access
> +     * via ld/st helpers. These are internal details, so we store the
> +     * mmu idx to do the access here instead of passing it around in 
> the
> +     * helpers.
> +     */
> +    int mmu_idx;
> +} S390Access;
> +
> +void access_prepare(S390Access *ret, CPUS390XState *env, vaddr vaddr,
> +                    int size, MMUAccessType access_type, int mmu_idx,
> +                    uintptr_t ra);
> +uint8_t access_get_byte(CPUS390XState *env, S390Access *access, int 
> offset,
> +                        uintptr_t ra);
> +void access_set_byte(CPUS390XState *env, S390Access *access, int 
> offset,
> +                     uint8_t byte, uintptr_t ra);
> +void access_memmove(CPUS390XState *env, S390Access *desta,
> +                    S390Access *srca, uintptr_t ra);
> +void access_memcpy_to_buf(CPUS390XState *env, uint8_t *dest,
> +                          S390Access *srca, uintptr_t ra);
> +void access_memcpy_from_buf(CPUS390XState *env, S390Access *desta,
> +                            const uint8_t *src, uintptr_t ra);
>  void probe_write_access(CPUS390XState *env, uint64_t addr, uint64_t 
> len,
>                          uintptr_t ra);
> 
> diff --git a/target/s390x/tcg/mem_helper.c 
> b/target/s390x/tcg/mem_helper.c
> index baf074240f..c8b0dd9e51 100644
> --- a/target/s390x/tcg/mem_helper.c
> +++ b/target/s390x/tcg/mem_helper.c
> @@ -126,23 +126,6 @@ static inline void
> cpu_stsize_data_ra(CPUS390XState *env, uint64_t addr,
>      }
>  }
> 
> -/* An access covers at most 4096 bytes and therefore at most two 
> pages. */
> -typedef struct S390Access {
> -    vaddr vaddr1;
> -    vaddr vaddr2;
> -    void *haddr1;
> -    void *haddr2;
> -    uint16_t size1;
> -    uint16_t size2;
> -    /*
> -     * If we can't access the host page directly, we'll have to do I/O 
> access
> -     * via ld/st helpers. These are internal details, so we store the
> -     * mmu idx to do the access here instead of passing it around in 
> the
> -     * helpers.
> -     */
> -    int mmu_idx;
> -} S390Access;
> -
>  /*
>   * With nonfault=1, return the PGM_ exception that would have been 
> injected
>   * into the guest; return 0 if no exception was detected.
> @@ -219,10 +202,10 @@ static int access_prepare_nf(S390Access *access,
> CPUS390XState *env,
>      return 0;
>  }
> 
> -static inline void access_prepare(S390Access *ret, CPUS390XState *env,
> -                                  vaddr vaddr, int size,
> -                                  MMUAccessType access_type, int 
> mmu_idx,
> -                                  uintptr_t ra)
> +void access_prepare(S390Access *ret, CPUS390XState *env,
> +                    vaddr vaddr, int size,
> +                    MMUAccessType access_type, int mmu_idx,
> +                    uintptr_t ra)
>  {
>      int exc = access_prepare_nf(ret, env, false, vaddr, size,
>                                  access_type, mmu_idx, ra);
> @@ -257,8 +240,8 @@ static void access_memset(CPUS390XState *env,
> S390Access *desta,
>      clear_helper_retaddr();
>  }
> 
> -static uint8_t access_get_byte(CPUS390XState *env, S390Access *access,
> -                               int offset, uintptr_t ra)
> +uint8_t access_get_byte(CPUS390XState *env, S390Access *access,
> +                        int offset, uintptr_t ra)
>  {
>      vaddr vaddr = access->vaddr1;
>      void *haddr = access->haddr1;
> @@ -277,8 +260,8 @@ static uint8_t access_get_byte(CPUS390XState *env,
> S390Access *access,
>      }
>  }
> 
> -static void access_set_byte(CPUS390XState *env, S390Access *access,
> -                            int offset, uint8_t byte, uintptr_t ra)
> +void access_set_byte(CPUS390XState *env, S390Access *access,
> +                     int offset, uint8_t byte, uintptr_t ra)
>  {
>      vaddr vaddr = access->vaddr1;
>      void *haddr = access->haddr1;
> @@ -301,8 +284,8 @@ static void access_set_byte(CPUS390XState *env,
> S390Access *access,
>   * Move data with the same semantics as memmove() in case ranges don't 
> overlap
>   * or src > dest. Undefined behavior on destructive overlaps.
>   */
> -static void access_memmove(CPUS390XState *env, S390Access *desta,
> -                           S390Access *srca, uintptr_t ra)
> +void access_memmove(CPUS390XState *env, S390Access *desta,
> +                    S390Access *srca, uintptr_t ra)
>  {
>      int len = desta->size1 + desta->size2;
> 
> @@ -342,6 +325,58 @@ static void access_memmove(CPUS390XState *env,
> S390Access *desta,
>      }
>  }
> 
> +/*
> + * Copy length bytes from a prepared guest access into a host buffer.
> + */
> +void access_memcpy_to_buf(CPUS390XState *env, uint8_t *dest,
> +                          S390Access *srca, uintptr_t ra)
> +{
> +    int len = srca->size1 + srca->size2;
> +
> +    /*
> +     * Fallback to slow access, just in case we don't have access
> +     * to all host pages.
> +     */
> +    if (user_or_likely(srca->haddr1 &&
> +                       (!srca->size2 || srca->haddr2))) {
> +        memcpy(dest, srca->haddr1, srca->size1);
> +
> +        if (unlikely(srca->size2)) {
> +            memcpy(dest + srca->size1, srca->haddr2, srca->size2);
> +        }
> +    } else {
> +        for (int i = 0; i < len; i++) {
> +            dest[i] = access_get_byte(env, srca, i, ra);
> +        }
> +    }
> +}
> +
> +/*
> + * Copy length bytes from a host buffer into a prepared guest access.
> + */
> +void access_memcpy_from_buf(CPUS390XState *env, S390Access *desta,
> +                            const uint8_t *src, uintptr_t ra)
> +{
> +    int len = desta->size1 + desta->size2;
> +
> +    /*
> +     * Fallback to slow access, just in case we don't have access
> +     * to all host pages.
> +     */
> +    if (user_or_likely(desta->haddr1 &&
> +                       (!desta->size2 || desta->haddr2))) {
> +        memcpy(desta->haddr1, src, desta->size1);
> +
> +        if (unlikely(desta->size2)) {
> +            memcpy(desta->haddr2, src + desta->size1, desta->size2);
> +        }
> +    } else {
> +        for (int i = 0; i < len; i++) {
> +            access_set_byte(env, desta, i, src[i], ra);
> +        }
> +    }
> +}
> +
>  static int mmu_idx_from_as(uint8_t as)
>  {
>      switch (as) {

Reviewed-by: Harald Freudenberger <freude@linux.ibm.com>

