Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BF9E606A31D
	for <qemu-devel@archiver.kernel.org>; Fri, 11 Dec 2026 07:35:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=Tj8j/xA+
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbvAJ-00028R-FX; Fri, 11 Dec 2026 02:35:39 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <uverma@linux.ibm.com>)
 id 1xbvAF-00027V-7L; Fri, 11 Dec 2026 02:35:37 -0500
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <uverma@linux.ibm.com>)
 id 1xbvAB-0001wk-9F; Fri, 11 Dec 2026 02:35:34 -0500
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BB50ROB441165; Fri, 11 Dec 2026 07:35:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=K0iaq9
 BGSTh1n9ntCDDP9DmYScyF+I5D+d6EYx2/59M=; b=Tj8j/xA+qWCiuWq60EXf9Z
 izqumtqa1RzO34cW0y68eWNVCKAGsiNATIodmrwa1mQJo9oC4AK4qAACsbpQa3fB
 1X0HXNrfdZhN2YM3lR8rsXucoYD7QFCRunYzBerGJXBM06DZ2udRACZ7jHkm0aEx
 NRszEgKJlU/CrSEcsIExZ0MW47hRHi57bfAaLG7ruoOPFrEdbUSSfk/QsDK6GuQH
 JDEgFEF24oIZRxd+19+9ZDzG71sc1+az2VUwv/lPp0lc1Z+914pizv6WJW7WBn3e
 IFyLfV47NcnJ8Ag91h9d5cwpaKs5e2SB15TkotpEVNOBMpwrT2QdtkulwDtxdH/A
 ==
Received: from ppma23.wdc07v.mail.ibm.com
 (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4je78uswsa-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Fri, 11 Dec 2026 07:35:15 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BB54JCq1116199; Fri, 11 Dec 2026 07:35:15 GMT
Received: from smtprelay07.dal12v.mail.ibm.com ([172.16.1.9])
 by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jfjxux0bv-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Fri, 11 Dec 2026 07:35:15 +0000 (GMT)
Received: from smtpav02.wdc07v.mail.ibm.com (smtpav02.wdc07v.mail.ibm.com
 [10.39.53.229])
 by smtprelay07.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 6BB7ZDL228705356
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 11 Dec 2026 07:35:13 GMT
Received: from smtpav02.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 758AC5805D;
 Fri, 11 Dec 2026 07:35:13 +0000 (GMT)
Received: from smtpav02.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 7943458058;
 Fri, 11 Dec 2026 07:35:01 +0000 (GMT)
Received: from [9.43.126.96] (unknown [9.43.126.96])
 by smtpav02.wdc07v.mail.ibm.com (Postfix) with ESMTP;
 Fri, 11 Dec 2026 07:35:00 +0000 (GMT)
Message-ID: <0774ffc5-7e3b-4714-844e-0cf35fb80d59@linux.ibm.com>
Date: Fri, 11 Dec 2026 13:04:58 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH v2 2/8] hw/loader: add load_elf_ram_sym_buf() for
 in-memory ELF loading
From: Utkarsh Verma <uverma@linux.ibm.com>
To: qemu-devel@nongnu.org, qemu-ppc@nongnu.org, aik@amd.com,
 nnmlinux@linux.ibm.com, avnish@linux.ibm.com, philmd@oss.qualcomm.com,
 alistair@alistair23.me, Peter Maydell <peter.maydell@linaro.org>,
 richard.henderson@linaro.org
Cc: pbonzini@redhat.com, th.huth@posteo.eu, sbhat@linux.ibm.com,
 harshpb@linux.ibm.com, amachhiw@linux.ibm.com, rathc@linux.ibm.com,
 balaton@eik.bme.hu, npiggin@gmail.com, marcandre.lureau@redhat.com,
 fam@euphon.net, alex.bennee@linaro.org
References: <20261002052605.605858-1-uverma@linux.ibm.com>
 <20261002052605.605858-3-uverma@linux.ibm.com>
 <09391c7e-d9e0-40fa-9ba5-382980c1f52f@linux.ibm.com>
 <6b2f5664-8940-4d55-8891-aa3f5bfbcf8c@linux.ibm.com>
Content-Language: en-US, en-ZM
In-Reply-To: <6b2f5664-8940-4d55-8891-aa3f5bfbcf8c@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAyOSBTYWx0ZWRfX3RytjR/ik8kv
 g8s/qsau5T81Z67BjLVTMkt9QcFUXYoYyi3uRjvHnCLBS2iBfE/R0/GhbSf3g/cWjhkP5PDT9he
 ldcSCWCItdoN3TMv3nDyAGb4q5gMrZSTHMz783cjhAIrxeTUSEdZfTwTN4Lx2fIyaWA5jmkJRjB
 jtLDG7CvtHOUVPYOC7bZUXIYFuwOtfZD/w1WgPAEXsD1nwDtRVmufV1CFn8z4CC36zR8bZ6a6gr
 INJLc1sHbniMQ+jdJf/klyIHqeYLAgn9dsZ08ljZ4oWIadcjYajclUP3BIES7pKJ063nmDK84dm
 Ej6SJv7nGVYMnjxgZixLw1cC9d4Oj6qO21jqhc1TGC3J5jeiBtOTEqHmNrTb0sjsrmuNthGpE6k
 VSPyJBLdRjr0OIBlz25GsmAHZKUbiCBfR93z09HnMXPKbLYbM0rbhYz4bFCzZwbvH4vcgvOVG+R
 IsBx2hv3+QfKqh9yITA==
X-Authority-Analysis: v=2.4 cv=Wv2+otfv c=1 sm=1 tr=0 ts=6b1ba7b4 cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=RzCfie-kr_QcCd8fBx8p:22 a=VnNF1IyMAAAA:8
 a=E13ru_NpK3v-ICAOvZsA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: k4y5q0KqyV_maCOck32itPNpJBPvl6mS
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAyOSBTYWx0ZWRfX6zpWQGNU0PBW
 0N0eINjrxI6v/H9tmvM3TbTYim6iotaUZxe/FX0F1EbD9Ziwj0L6ks32tdbw+zU2tvDGsQY7r8D
 hF4GhLNxbWAl53TRim+64KxFZQZLp9g=
X-Proofpoint-ORIG-GUID: ybm0gN-HAD_ZMOYZgWLKvZSgpFRmDDAl
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_02,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 impostorscore=0 malwarescore=0 adultscore=0 clxscore=1015
 phishscore=0 bulkscore=0 spamscore=0 lowpriorityscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110029
Received-SPF: pass client-ip=148.163.158.5; envelope-from=uverma@linux.ibm.com;
 helo=mx0b-001b2d01.pphosted.com
X-Spam_score_int: -26
X-Spam_score: -2.7
X-Spam_bar: --
X-Spam_report: (-2.7 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-15.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Peter and Richard,

I see below entry for generic loader section in MAINTAINERS file:

Generic Loader
M: Alistair Francis <alistair@alistair23.me>
S: Maintained
F: hw/core/generic-loader.c
F: hw/core/uboot_image.h
F: include/hw/core/generic-loader.h
F: docs/system/generic-loader.rst
F: tests/qtest/hexloader-test.c
F: tests/data/hex-loader/test.hex

However, it does not include below files:

   $ ./scripts/get_maintainer.pl -f hw/core/loader.c
   get_maintainer.pl: No maintainers found, printing recent contributors.
   get_maintainer.pl: Do not blindly cc: them on patches!  Use common sense.
   <snip>

   $ ./scripts/get_maintainer.pl -f include/hw/core/loader.h
   get_maintainer.pl: No maintainers found, printing recent contributors.
   get_maintainer.pl: Do not blindly cc: them on patches!  Use common sense.
   <snip>

   $ ./scripts/get_maintainer.pl -f include/hw/elf_ops.h.inc
   get_maintainer.pl: No maintainers found, printing recent contributors.
   get_maintainer.pl: Do not blindly cc: them on patches!  Use common sense.

Could you please suggest if these files should be listed under generic 
loader or does it need a separate maintainer entry with listed 
reviewer/maintainer?

Thanks,
Utkarsh

On 12/10/26 2:26 PM, Utkarsh Verma wrote:
> Hi Philippe and Alistair,
> 
> Could you please suggest who may be able to help review hw/loader 
> specific changes?
> 
> Thanks,
> Utkarsh
> 
> On 10/6/26 1:40 PM, Utkarsh Verma wrote:
>> + Alistair and Philippe
>>
>> Hi Alistair and Philippe,
>> Could you please share your feedback on this new ELF loader from 
>> buffer function. Or suggest someone who may help to review this.
>> Also, hw/core/loader.c file has no entry in the MAINTAINERS file. So, 
>> should we add the file under Generic loader section only?
>>
>> Regards,
>> Utkarsh
>>
>> On 10/2/26 10:55 AM, uverma@linux.ibm.com wrote:
>>> From: Utkarsh Verma <uverma@linux.ibm.com>
>>>
>>> Add a new public API load_elf_ram_sym_buf() that loads an ELF image
>>> from a caller-supplied memory buffer rather than a file path.
>>> The implementation creates a temporary file via g_file_open_tmp(), then
>>> reuses the existing load_elf32/load_elf64 paths.
>>>
>>> To support per-segment inspection by callers (e.g. detecting VoF
>>> firmware segments), extend the internal load_elf{32,64} template
>>> (elf_ops.h.inc) with an optional segment_fn_t callback that is
>>> invoked once for every PT_LOAD segment after its load address is
>>> resolved. Returning false from the callback aborts the load with
>>> ELF_LOAD_FAILED.
>>>
>>> AI-used-for: code
>>> Signed-off-by: Utkarsh Verma <uverma@linux.ibm.com>
>>> ---
>>> Chaneglog:
>>> v2:
>>> - Replaced memfd_create() with g_file_open_tmp()
>>> - Replaced write() call with qemu_write_full()
>>> ---
>>>   hw/core/loader.c         | 81 +++++++++++++++++++++++++++++++++++++++-
>>>   include/hw/core/loader.h | 30 +++++++++++++++
>>>   include/hw/elf_ops.h.inc | 12 +++++-
>>>   3 files changed, 120 insertions(+), 3 deletions(-)
>>>
>>> diff --git a/hw/core/loader.c b/hw/core/loader.c
>>> index 5cbfba0a86..fa04c59ed0 100644
>>> --- a/hw/core/loader.c
>>> +++ b/hw/core/loader.c
>>> @@ -510,12 +510,14 @@ ssize_t load_elf_ram_sym(const char *filename,
>>>           ret = load_elf64(filename, fd, elf_note_fn,
>>>                            translate_fn, translate_opaque, must_swab,
>>>                            pentry, lowaddr, highaddr, pflags, 
>>> elf_machine,
>>> -                         clear_lsb, data_swab, as, load_rom, sym_cb);
>>> +                         clear_lsb, data_swab, as, load_rom, sym_cb,
>>> +                         NULL, NULL);
>>>       } else {
>>>           ret = load_elf32(filename, fd, elf_note_fn,
>>>                            translate_fn, translate_opaque, must_swab,
>>>                            pentry, lowaddr, highaddr, pflags, 
>>> elf_machine,
>>> -                         clear_lsb, data_swab, as, load_rom, sym_cb);
>>> +                         clear_lsb, data_swab, as, load_rom, sym_cb,
>>> +                         NULL, NULL);
>>>       }
>>>       if (ret > 0) {
>>> @@ -527,6 +529,81 @@ ssize_t load_elf_ram_sym(const char *filename,
>>>       return ret;
>>>   }
>>> +ssize_t load_elf_ram_sym_buf(const uint8_t *buf, size_t buflen,
>>> +                              uint64_t (*elf_note_fn)(void *, void 
>>> *, bool),
>>> +                              uint64_t (*translate_fn)(void *, 
>>> uint64_t),
>>> +                              void *translate_opaque, uint64_t *pentry,
>>> +                              uint64_t *lowaddr, uint64_t *highaddr,
>>> +                              uint32_t *pflags, int elf_data_order,
>>> +                              int elf_machine, int clear_lsb, int 
>>> data_swab,
>>> +                              AddressSpace *as, bool load_rom,
>>> +                              symbol_fn_t sym_cb,
>>> +                              segment_fn_t segment_fn, void 
>>> *segment_opaque)
>>> +{
>>> +    const int host_data_order = HOST_BIG_ENDIAN ? ELFDATA2MSB : 
>>> ELFDATA2LSB;
>>> +    int fd, must_swab;
>>> +    ssize_t ret = ELF_LOAD_FAILED;
>>> +    uint8_t e_ident[EI_NIDENT];
>>> +    gchar *tmp_path = NULL;
>>> +    GError *gerr = NULL;
>>> +
>>> +    fd = g_file_open_tmp("qemu-elf-buf-XXXXXX", &tmp_path, &gerr);
>>> +    if (fd < 0) {
>>> +        error_report("load_elf_ram_sym_buf: %s", gerr->message);
>>> +        g_error_free(gerr);
>>> +        return ELF_LOAD_FAILED;
>>> +    }
>>> +    g_unlink(tmp_path);
>>> +    g_free(tmp_path);
>>> +
>>> +    if (qemu_write_full(fd, buf, buflen) != buflen) {
>>> +        error_report("load_elf_ram_sym_buf: write: %s", 
>>> strerror(errno));
>>> +        goto fail;
>>> +    }
>>> +
>>> +    lseek(fd, 0, SEEK_SET);
>>> +    if (read(fd, e_ident, sizeof(e_ident)) != sizeof(e_ident)) {
>>> +        goto fail;
>>> +    }
>>> +    if (e_ident[0] != ELFMAG0 ||
>>> +        e_ident[1] != ELFMAG1 ||
>>> +        e_ident[2] != ELFMAG2 ||
>>> +        e_ident[3] != ELFMAG3) {
>>> +        ret = ELF_LOAD_NOT_ELF;
>>> +        goto fail;
>>> +    }
>>> +
>>> +    if (elf_data_order != ELFDATANONE && elf_data_order != 
>>> e_ident[EI_DATA]) {
>>> +        ret = ELF_LOAD_WRONG_ENDIAN;
>>> +        goto fail;
>>> +    }
>>> +
>>> +    must_swab = host_data_order != e_ident[EI_DATA];
>>> +
>>> +    lseek(fd, 0, SEEK_SET);
>>> +    if (e_ident[EI_CLASS] == ELFCLASS64) {
>>> +        ret = load_elf64("(buffer)", fd, elf_note_fn,
>>> +                         translate_fn, translate_opaque, must_swab,
>>> +                         pentry, lowaddr, highaddr, pflags, 
>>> elf_machine,
>>> +                         clear_lsb, data_swab, as, load_rom, sym_cb,
>>> +                         segment_fn, segment_opaque);
>>> +    } else {
>>> +        ret = load_elf32("(buffer)", fd, elf_note_fn,
>>> +                         translate_fn, translate_opaque, must_swab,
>>> +                         pentry, lowaddr, highaddr, pflags, 
>>> elf_machine,
>>> +                         clear_lsb, data_swab, as, load_rom, sym_cb,
>>> +                         segment_fn, segment_opaque);
>>> +    }
>>> +
>>> +    if (ret > 0) {
>>> +        debuginfo_report_elf("(buffer)", fd, 0);
>>> +    }
>>> +
>>> + fail:
>>> +    close(fd);
>>> +    return ret;
>>> +}
>>> +
>>>   static void bswap_uboot_header(uboot_image_header_t *hdr)
>>>   {
>>>   #if !HOST_BIG_ENDIAN
>>> diff --git a/include/hw/core/loader.h b/include/hw/core/loader.h
>>> index d9431e8a8d..b67b2ca013 100644
>>> --- a/include/hw/core/loader.h
>>> +++ b/include/hw/core/loader.h
>>> @@ -156,6 +156,36 @@ ssize_t load_elf_ram_sym(const char *filename,
>>>                            int clear_lsb, int data_swab,
>>>                            AddressSpace *as, bool load_rom, 
>>> symbol_fn_t sym_cb);
>>> +/*
>>> + * segment_fn_t:
>>> + * Per-PT_LOAD segment callback for load_elf_ram_sym_buf().
>>> + */
>>> +typedef bool (*segment_fn_t)(void *opaque,
>>> +                             uint64_t paddr, uint64_t vaddr,
>>> +                             uint64_t filesz, uint64_t memsz);
>>> +
>>> +/*
>>> + * load_elf_ram_sym_buf:
>>> + * @buf: pointer to an in-memory ELF image
>>> + * @buflen: size of @buf in bytes
>>> + * @segment_fn: optional per-PT_LOAD callback
>>> + * @segment_opaque: opaque data passed to @segment_fn
>>> + *
>>> + * Identical to load_elf_ram_sym() but loads from a caller-supplied
>>> + * memory buffer instead of a file.  All other parameters have the
>>> + * same meaning as load_elf_ram_sym().
>>> + */
>>> +ssize_t load_elf_ram_sym_buf(const uint8_t *buf, size_t buflen,
>>> +                             uint64_t (*elf_note_fn)(void *, void *, 
>>> bool),
>>> +                             uint64_t (*translate_fn)(void *, 
>>> uint64_t),
>>> +                             void *translate_opaque, uint64_t *pentry,
>>> +                             uint64_t *lowaddr, uint64_t *highaddr,
>>> +                             uint32_t *pflags, int elf_data_order,
>>> +                             int elf_machine, int clear_lsb, int 
>>> data_swab,
>>> +                             AddressSpace *as, bool load_rom,
>>> +                             symbol_fn_t sym_cb,
>>> +                             segment_fn_t segment_fn, void 
>>> *segment_opaque);
>>> +
>>>   /** load_elf_as:
>>>    * Same as load_elf_ram_sym(), but always loads the elf as ROM
>>>    */
>>> diff --git a/include/hw/elf_ops.h.inc b/include/hw/elf_ops.h.inc
>>> index 044e72de2a..a2c9b52bf9 100644
>>> --- a/include/hw/elf_ops.h.inc
>>> +++ b/include/hw/elf_ops.h.inc
>>> @@ -321,7 +321,9 @@ static ssize_t glue(load_elf, SZ)(const char 
>>> *name, int fd,
>>>                                     uint32_t *pflags, int elf_machine,
>>>                                     int clear_lsb, int data_swab,
>>>                                     AddressSpace *as, bool load_rom,
>>> -                                  symbol_fn_t sym_cb)
>>> +                                  symbol_fn_t sym_cb,
>>> +                                  segment_fn_t segment_fn,
>>> +                                  void *segment_opaque)
>>>   {
>>>       struct elfhdr ehdr;
>>>       struct elf_phdr *phdr = NULL, *ph;
>>> @@ -504,6 +506,14 @@ static ssize_t glue(load_elf, SZ)(const char 
>>> *name, int fd,
>>>                   addr = ph->p_paddr;
>>>               }
>>> +            if (segment_fn) {
>>> +                if (!segment_fn(segment_opaque, addr, ph->p_vaddr,
>>> +                                file_size, mem_size)) {
>>> +                    ret = ELF_LOAD_FAILED;
>>> +                    goto fail;
>>> +                }
>>> +            }
>>> +
>>>               if (data_swab) {
>>>                   elf_word j;
>>>                   for (j = 0; j < file_size; j += (1 << data_swab)) {
>>
> 


