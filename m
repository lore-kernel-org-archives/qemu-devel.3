Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FF3F606A31A
	for <qemu-devel@archiver.kernel.org>; Fri, 11 Dec 2026 17:42:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=b9mlfMFg;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eKTmcTmx
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xc4dg-0001KZ-Ek; Fri, 11 Dec 2026 12:42:36 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xc4de-0001H8-FR
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 12:42:34 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xc4dc-0005hl-EQ
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 12:42:34 -0500
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BBGuTSL297974
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 17:42:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 yLmTx1o0oARPkW77/KF0zWIz3hGkgjfmUNfbahNzOiA=; b=b9mlfMFgVgO6BFh/
 FwRSs/hzPQcZWb+Qy9dxa4RNvO/5nb7ef1o98Y1Hqn3a6VMyaKOzIYB++mNuU9vf
 zyVztoZhhxhDcvyQvty9ZasHQ6cdMb07XRl58d92A1CFt+JMC/5YeLaYmLabhA7o
 k/HcLcycrMgXLv5FD52QLvjJj+Cpxrpx2LftmDTjtxwRkckwf3tC+HLd3tV7DkNv
 ktT8OGUz6gfQAn8yB4s7no1bNG/x1ZPa2gfXFuCjhnK0UqWLtmjERaa+HjU8mQ5Y
 dr0qUe5TfFRNWqHL09B7FLJd+s56mCcngk6d3M48QCYJtDYzjNY28Sz/GMoB/6Fq
 xdw06Q==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com
 [74.125.82.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg5xbbrud-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 17:42:30 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id
 5a478bee46e88-341eff9e381so2200293eec.1
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 09:42:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797010950; x=1797615750; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=yLmTx1o0oARPkW77/KF0zWIz3hGkgjfmUNfbahNzOiA=;
 b=eKTmcTmxy3AkGocuNySVtkzOyAcP8/fkNyyFTmE16AKjAIMcP92RLr/UwcQIVyA7f0
 9WsKnnl2pd8fc+Z1FBF/oVFOgUSya4XjifQZBNhi3COCvnYlvQ3XuA16mitYT4rQAu1H
 0oEh5LVN6n4/CIusDTSRVFZNWiB3pbSknx+hrOVwiUaBYt5PESUjcrDRms1YDcsT2ahv
 YquF/piZFqfzkl6LZ2pPeUKM8YkZiNRB79TM0O7F5vWn0VKrSlE3wxkqP/qnt2ArdoU6
 Z5FmZls5cl0e3X+GfOaiJXD9+MeoUTzS5rdhxDJ53oB2/pqfGmZ7zpMf6UFAH7FIv6xE
 TNxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797010950; x=1797615750;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=yLmTx1o0oARPkW77/KF0zWIz3hGkgjfmUNfbahNzOiA=;
 b=ES7o2cwXBjrixR4PGw73IQt92LRpWIMHTa+QZyDvwXgRGqr+9/JjlWGzRjOUcWwToL
 +7dxs5XujyooJxzhcoBXzp+2U4pa4fVhGfaj5j41rkSHujM/7+vo2q2s3KLuW7LEUilG
 rDaqdRFKaz2CtL+nFhVZVjPKKgVjM8axhLgxvAjMW6ASNJ21A8sl03axjJ+PCrIfh5nR
 MhLr/oahE+szr9kgTmBUxR1tBnODXA9Q+mRo+LjULpkhVxD78huA7f9XH347BL4oAt/A
 EFqk0dIq//ygOttfIcanMPyci2zcje+poJlsyTij73XLEiUBQlEjahKe84n+jQGXP8UT
 KR+Q==
X-Forwarded-Encrypted: i=1;
 AL+hErF/vswiEpDL9XV7hUJofgiMWq/XKFfbSdPsmAc12lFWkDMLFsmKZKp/2W4FoBW3WjVCoVV01va7tPZF@nongnu.org
X-Gm-Message-State: AB4q+uHuoI1i7B6b93Zf9Gd3AFYZw/l/2rm8HaXBW81L5xhNaJVwrJ3T
 eh1HIaK7yJ9pvU7i+5Abnsydfg8/SgPCklWNFzqoUkAeqkpKj5AtBf7HCtNQ7mrk7noD3y4QzRs
 F5KfRQi0ZNDr4qLkSScgI16P8jV+ReU6WhxK9hqmxEdIlwmf0+e1uI4u3jg==
X-Gm-Gg: AZFdTZcabU0wj6QpXZzGUZNqgMQ8dOGSeTL6KFuP1eiEntDWeVUPC6x9fUcE6bzovdX
 bEpsuoQnrj+vNj6ctGb9ubcACnequUazm/JEFHh5sTf/Xhjv1uj9/f8ccZowxAR/yRRoDSlTH5K
 6JU6HOO0CRTPdeoSWbo4xEeuzUdJSMpbS2Z6opbeZawBIO3EAp93nzxr1ZhhtqKBC7zlhfqAjKF
 LAjmkUCNSh/tVvL62NtYzHThJmXmD1Gib3qArYk7IQAi9uKPF0Uym1+zXxeZmwxJs7qf9zXX3If
 O5+jjs3Dym5l8tYUzMtzSKwXMWeS0LqE/ecwNaJepmD6OM+9OWFI1iIjX+/25U0y2omDWSbCzKS
 SI1etg/W7VHjkPHzCAC7RTeGwPSk4cj8aWc4himI2OP/qEox7gjtWiteW/dRNooWU9r6V9sTF0a
 VP4zR3wKnw/uLT8v251IncAEHbpC0lQWVDyo1+hCGQ1pA=
X-Received: by 2002:a05:7300:72cf:b0:376:6aea:ab with SMTP id
 5a478bee46e88-389e34566dfmr3276533eec.3.1797010949602; 
 Fri, 11 Dec 2026 09:42:29 -0800 (PST)
X-Received: by 2002:a05:7300:72cf:b0:376:6aea:ab with SMTP id
 5a478bee46e88-389e34566dfmr3276498eec.3.1797010948905; 
 Fri, 11 Dec 2026 09:42:28 -0800 (PST)
Received: from [192.168.1.199] (192-80-163-190.dyn.novuscom.net.
 [192.80.163.190]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-389e776d434sm9261141eec.13.2026.12.11.09.42.28
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 11 Dec 2026 09:42:28 -0800 (PST)
Message-ID: <18688e0b-af17-4e43-b632-d24b0dc22991@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 09:42:27 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 46/48] hw/pci: unconditionally expose the 'loadparm'
 property
To: =?UTF-8?Q?Daniel_P=2E_Berrang=C3=A9?= <berrange@redhat.com>,
 qemu-devel@nongnu.org
Cc: Yonggang Luo <luoyonggang@gmail.com>,
 Markus Armbruster <armbru@redhat.com>,
 =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
References: <20261211124026.1712681-1-berrange@redhat.com>
 <20261211124026.1712681-47-berrange@redhat.com>
From: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261211124026.1712681-47-berrange@redhat.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: nGq9xCkd0FRBr9fuLatY5qYFSLzS2EN1
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA3MCBTYWx0ZWRfX4fHFSXf6e1HW
 raxmsunSPJUl4m0e9CvqpztXDy4FkF/+cXHmJCbqGLo4Dn79mRT2ZgYz5592tskh8FS92JA6BWP
 L2xJLT9PsGVG7XleSxprFhTg016qf1FmdRY0XoZ4j2qbNGM6YpctlLyG7+d26jD3nefOa4CKeqE
 s6qFRWziZI2go4z0YUgj3QBm5yvOpaIDb6gtglTpgZedPCZ+xwVhL/gXSuuuz9u1jrAj7xUiXUZ
 Il1EWR7XiyhFMkXPBkt9VXNICMNszYHG2MNDHYHAdj5cOnG98+1BoB3cyfmdbVPrgFox2Vs2jh1
 hPRy5APIkUEpToKLbJct/o4O5aeyrT6ZNoJViAkyeP5zGsGise19h+yVnf++OZNV/onKeqs3DmF
 7mnobXwKhWSDCJjUs65mlYjjvudRQ6UOFciRm7B/7+k81l0n7x+llWZXlDH4aK+tKAMFxU4ePQB
 tvFFPrkv5Tg+w/1yhfg==
X-Proofpoint-GUID: nGq9xCkd0FRBr9fuLatY5qYFSLzS2EN1
X-Authority-Analysis: v=2.4 cv=LLPz05W9 c=1 sm=1 tr=0 ts=6b1c3606 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=9852oil1ID9t5xBSyQ/BEA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=pGLkceISAAAA:8 a=20KFwNOVAAAA:8 a=aD-SMX6-MVHpLzKhlLoA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA3MCBTYWx0ZWRfX172PDnlK2AKU
 V9/g7xeR0oGaQ6Wvw38kiNW5dbeFDRae22zRVuMbcTQ87IVLWXt7ROvTC68z9h1UfP/40nSI6e/
 PuAV7sikkunXyMxAe3cKBhXwbp9RPJI=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_04,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 lowpriorityscore=0 adultscore=0 malwarescore=0 suspectscore=0
 priorityscore=1501 phishscore=0 impostorscore=0 spamscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110070
Received-SPF: pass client-ip=205.220.168.131;
 envelope-from=pierrick.bouvier@oss.qualcomm.com;
 helo=mx0a-0031df01.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/11/2026 4:40 AM, Daniel P. Berrangé wrote:
> From: Yonggang Luo <luoyonggang@gmail.com>
> 
> With the multi-target work, the goal is to move to a single
> unified QOM tree that applies universally across all targets.
> This complements the migration away from instance level
> properties to class level properties, which again aims to
> ensure a statically defined stable QOM object model for each
> class.
> 
> This requires that properties are either unconditionally
> registered in the class, with invalid options rejected
> at runtime (for example, during realize()), or that distinct
> subclasses are used for specialized use cases that need a
> distinct impl for some targets.
> 
> It is harmless to have the 'loadparm' property registered
> unconditionally so take the simple option.
> 
> Signed-off-by: Yonggang Luo <luoyonggang@gmail.com>
> [DB: check 'has_loadparam' field on MachineClass instead
>      of 'target_s390x()']
> Signed-off-by: Daniel P. Berrangé <berrange@redhat.com>
> ---
>  hw/pci/pci.c               | 20 ++++++++++++--------
>  hw/s390x/s390-virtio-ccw.c |  1 +
>  include/hw/core/boards.h   |  4 ++++
>  3 files changed, 17 insertions(+), 8 deletions(-)
> 
> diff --git a/hw/pci/pci.c b/hw/pci/pci.c
> index 57072590b11..c584630b043 100644
> --- a/hw/pci/pci.c
> +++ b/hw/pci/pci.c
> @@ -2891,8 +2891,15 @@ static char *pci_qdev_property_get_loadparm(Object *obj, Error **errp)
>  static void pci_qdev_property_set_loadparm(Object *obj, const char *value,
>                                         Error **errp)
>  {
> +    MachineClass *mc = MACHINE_CLASS(
> +        object_get_class(OBJECT(current_machine)));
>      void *lp_str;
>  
> +    if (!mc->has_loadparm) {
> +        error_setg(errp, "'loadparm' is not supported on this machine type");
> +        return;
> +    }
> +
>      if (object_property_get_int(obj, "bootindex", NULL) < 0) {
>          error_setg(errp, "'loadparm' is only valid for boot devices");
>          return;
> @@ -2910,14 +2917,11 @@ void pci_qdev_property_add_specifics(DeviceClass *dc)
>  {
>      ObjectClass *oc = OBJECT_CLASS(dc);
>  
> -    /* The loadparm property is only supported on s390x */
> -    if (target_s390x()) {
> -        object_class_property_add_str(oc, "loadparm",
> -                                      pci_qdev_property_get_loadparm,
> -                                      pci_qdev_property_set_loadparm);
> -        object_class_property_set_description(oc, "loadparm",
> -                                              "load parameter (s390x only)");
> -    }
> +    object_class_property_add_str(oc, "loadparm",
> +                                  pci_qdev_property_get_loadparm,
> +                                  pci_qdev_property_set_loadparm);
> +    object_class_property_set_description(oc, "loadparm",
> +                                          "load parameter (s390x only)");
>  }
>  
>  MemoryRegion *pci_address_space(PCIDevice *dev)
> diff --git a/hw/s390x/s390-virtio-ccw.c b/hw/s390x/s390-virtio-ccw.c
> index 3e14df4800f..789d702d6a7 100644
> --- a/hw/s390x/s390-virtio-ccw.c
> +++ b/hw/s390x/s390-virtio-ccw.c
> @@ -884,6 +884,7 @@ static void ccw_machine_class_init(ObjectClass *oc, const void *data)
>      mc->has_hotpluggable_cpus = true;
>      mc->smp_props.books_supported = true;
>      mc->smp_props.drawers_supported = true;
> +    mc->has_loadparm = true;
>      assert(!mc->get_hotplug_handler);
>      mc->get_hotplug_handler = s390_get_hotplug_handler;
>      mc->cpu_index_to_instance_props = s390_cpu_index_to_props;
> diff --git a/include/hw/core/boards.h b/include/hw/core/boards.h
> index eadcb68120c..3fab1d26928 100644
> --- a/include/hw/core/boards.h
> +++ b/include/hw/core/boards.h
> @@ -262,6 +262,9 @@ typedef struct {
>   * @get_valid_cpu_types:
>   *    Returns a list of valid CPU types for this board. May be NULL
>   *    if not needed.
> + * @has_loadparm:
> + *    Whether the machine supports use of the 'loadparm' property
> + *    on bootable devices.
>   */
>  struct MachineClass {
>      /*< private >*/
> @@ -318,6 +321,7 @@ struct MachineClass {
>      bool numa_mem_supported;
>      bool auto_enable_numa;
>      bool cpu_cluster_has_numa_boundary;
> +    bool has_loadparm;
>      SMPCompatProps smp_props;
>      const char *default_ram_id;
>  

Let's rely on a new interface instead of adding another bool in
machineclass.

