Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E27E0606A32C
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 13:30:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=SnBDh8Rd
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYNvH-00054g-K9; Tue, 01 Dec 2026 08:29:31 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <farman@linux.ibm.com>)
 id 1xYNvC-000548-Hv; Tue, 01 Dec 2026 08:29:27 -0500
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <farman@linux.ibm.com>)
 id 1xYNvA-000567-LP; Tue, 01 Dec 2026 08:29:26 -0500
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B1D4huh1876135; Tue, 1 Dec 2026 13:29:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=gafmkQ
 9NGRLR4q2OaORTnhED3dmwbLaiS8XkxS+/AEc=; b=SnBDh8RdoX02HO6/SluiYh
 fm1P+Ob/oXv6mL9iA5Kv98zpde0zTXIk5PGSgSCA9oeLUT2BN0AuqcrjcAk3xzyt
 5hK+2UONz4KoSY8rDzHkWlEhCsztJDleMu5HU/OsZGdWnozjZIEOYg5Sd9ABJvnb
 ysrNwpwIw36P0l244JN/iXd3awVDNonuKY+HZ05SHapDr2wGg9i1EZWs5+q2OdCN
 3NAFUiHNs2hbdjyeG+On2fV1weRJiT/sOJ/ZQdH7g7vD9+O+CtCjMLvbDJ6FfJMR
 vKwiMo5h1xON3M0+3wusj5HaQkH/roexw+IqKf3xo5SEhX3tGdrclgBousPSIV6Q
 ==
Received: from ppma22.wdc07v.mail.ibm.com
 (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4j7pku4706-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Tue, 01 Dec 2026 13:29:21 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B1D4IQn879874; Tue, 1 Dec 2026 13:29:21 GMT
Received: from smtprelay02.wdc07v.mail.ibm.com ([172.16.1.69])
 by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4j89nvhcyn-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 01 Dec 2026 13:29:21 +0000 (GMT)
Received: from smtpav02.wdc07v.mail.ibm.com (smtpav02.wdc07v.mail.ibm.com
 [10.39.53.229])
 by smtprelay02.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 6B1DTJ6624314524
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 1 Dec 2026 13:29:19 GMT
Received: from smtpav02.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id C767A5805F;
 Tue,  1 Dec 2026 13:29:19 +0000 (GMT)
Received: from smtpav02.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id CB7685805D;
 Tue,  1 Dec 2026 13:29:18 +0000 (GMT)
Received: from [9.61.139.144] (unknown [9.61.139.144])
 by smtpav02.wdc07v.mail.ibm.com (Postfix) with ESMTP;
 Tue,  1 Dec 2026 13:29:18 +0000 (GMT)
Message-ID: <49569612-07a8-451b-9603-0eeda9d96a1c@linux.ibm.com>
Date: Tue, 1 Dec 2026 08:29:18 -0500
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH for 11.2 v2] backends/iommufd: Delete FD during backend
 cleanup
To: "Duan, Zhenzhong" <zhenzhong.duan@intel.com>,
 "qemu-devel@nongnu.org" <qemu-devel@nongnu.org>,
 "Liu, Yi L" <yi.l.liu@intel.com>, Eric Auger <eric.auger@redhat.com>
Cc: "qemu-s390x@nongnu.org" <qemu-s390x@nongnu.org>,
 Matthew Rosato <mjrosato@linux.ibm.com>,
 Omar Elghoul <oelghoul@linux.ibm.com>
References: <20261130211450.3871691-1-farman@linux.ibm.com>
 <IA3PR11MB91367958D9EDF32DDB8B755F924D2@IA3PR11MB9136.namprd11.prod.outlook.com>
Content-Language: en-US
From: Eric Farman <farman@linux.ibm.com>
Autocrypt: addr=farman@linux.ibm.com; keydata=
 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
 y8m0x6unNti2MZIUMy0m2gcE
In-Reply-To: <IA3PR11MB91367958D9EDF32DDB8B755F924D2@IA3PR11MB9136.namprd11.prod.outlook.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Authority-Analysis: v=2.4 cv=KZZHIgYD c=1 sm=1 tr=0 ts=6b0ecbb1 cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=RzCfie-kr_QcCd8fBx8p:22 a=VwQbUJbxAAAA:8
 a=VnNF1IyMAAAA:8 a=QyXUC8HyAAAA:8 a=orqYuMe409QzmQZko54A:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA1MiBTYWx0ZWRfX6TD/Ld7RwKBt
 O/NPei+Lc8z/RHgVud5tUrHnggjT7WDwx2H1nqPAAXfbFP1y4DfZnKw82+2MHnS06Aja5U6PAfR
 LhkacOXca0w+Eet7FLpLXs0oeAsOnEzpQaxZnmz/MfR4xJQtS4VnievwCblGwUH9VBzfDA4w4Ci
 dEinwwqWMe5sDGdDtHriWXLiviDPCp+UAdQnHBC14VEiDZTexe0KJ7i8excwCWqqeDzY1fkC0gQ
 gdqiS1il40LS7xs3IHuWvnRg1eFgFuoxaXC1V/Ob2o+outbWGEltW2QNDcISbyh3vaxuh/rW4gk
 Zb+Dd9L7qg4QSQHmJWmKXfaFFAeAo9mkhwYMELClm9kqugyOLkHMG/GKLmQI//wInQPOKj5yDCu
 yCHqIj1lAOEHusfNkevFd9ItOnoUZtUY0DwBklgkDCNPgiNPsSQcIjuqHNtxppXB0F4Ts+DEMOz
 1bwLDtWPMS/AH/Gs2SQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA1MiBTYWx0ZWRfX25RUsm6Oc4o0
 K9b3CnvxcnMbrv6NQTZU60Tn9SQUy58C714P2ookirKT2cMBu+gVCmvGVtGCQz2kVGqAs6i1vjn
 ggBRm/xfZytGGerw2xEske8iu1ogtCE=
X-Proofpoint-ORIG-GUID: e_96YaHLM7KZmETks9OrgtUArkkxy-7n
X-Proofpoint-GUID: e_96YaHLM7KZmETks9OrgtUArkkxy-7n
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 malwarescore=0 adultscore=0 spamscore=0
 suspectscore=0 lowpriorityscore=0 priorityscore=1501 clxscore=1015
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010052
Received-SPF: pass client-ip=148.163.158.5; envelope-from=farman@linux.ibm.com;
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
X-Spam-Status: No, score=-15.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/1/26 2:29 AM, Duan, Zhenzhong wrote:
> 
> 
>> -----Original Message-----
>> From: Eric Farman <farman@linux.ibm.com>
>> Subject: [PATCH for 11.2 v2] backends/iommufd: Delete FD during backend
>> cleanup
>>
>> Commit de8002534892 ("migration/cpr: forbid saving duplicate CprFds into
>> hash table") added enforcement that the hash of file descriptors be stored
>> under a unique key, and will reject duplicates in the table.
>> When using a device with an iommufd backend, performing an unplug and
>> replug presents the following messages and subsequent hang as reported by
>> the host kernel:
>>
>>   virtqemud[1172]: internal error: unable to execute QEMU command
>>     'object- add': cpr fd 'iommufd0' id 0 is already registered
>>   virtqemud[1172]: internal error: unable to execute QEMU command
>>     'closefd': File descriptor named 'iommufd' not found
>>   kernel: mlx5_vfio_pci 0004:00:00.0: No device request channel
>>     registered, blocked until released by user
>>
>> What is missing is the cleanup of the iommufd fd upon the unplug, such that
>> a re-plug is able to create a new connection with a new fd.
>> Add this to the iommufd_backend_prepare_delete() routine once the user
>> count drops to zero, to allow subsequent (re)plugs to succeed.
>>
>> Fixes: 2a3f0a59bd64 ("vfio/iommufd: preserve descriptors")
>> Link: https://lore.kernel.org/qemu-devel/133cca35-7ff1-4010-9ad9-
>> 4b3e32ed3e17@linux.ibm.com/
>> Reviewed-by: Zhenzhong Duan <zhenzhong.duan@intel.com>
>> Signed-off-by: Eric Farman <farman@linux.ibm.com>
>> ---
>>
>> Notes:
>>     v1->v2:
>>      - [ZD] Add explicit close(fd) in the cleanup path
>>     v1: https://lore.kernel.org/qemu-devel/20261113134335.2451039-1-
>> farman@linux.ibm.com/
>>
>> backends/iommufd.c | 5 +++++
>> 1 file changed, 5 insertions(+)
>>
>> diff --git a/backends/iommufd.c b/backends/iommufd.c index
>> ecf4caee1a8..ef3b41e7788 100644
>> --- a/backends/iommufd.c
>> +++ b/backends/iommufd.c
>> @@ -72,6 +72,11 @@ static bool iommufd_backend_prepare_delete(UserCreatable
>> *uc, Error **errp)
>>                     object_get_canonical_path_component(OBJECT(uc)), be-
>>> users);
>>          return false;
>>      }
>> +    if (!be->owned) {
>> +        cpr_delete_fd(iommufd_fd_name(be), 0);
>> +        close(be->fd);
>> +        be->fd = -1;
>> +    }
>>      return true;
>> }
> 
> Sorry, I wasn't clear. I'd prefer to close the FD in the finalize
> callback, if complete() fails, prepare_delete() is never called,
> so the FD would still leak. Something like below would cover
> both paths:

Ah, apologies, I obviously didn't understand the lifecycle here... I'll 
update.

> 
> @@ -41,7 +41,7 @@ static void iommufd_backend_finalize(Object *obj)
>   {
>       IOMMUFDBackend *be = IOMMUFD_BACKEND(obj);
> 
> -    if (be->owned) {
> +    if (be->fd >= 0) {
>           close(be->fd);
>           be->fd = -1;
>       }
> 
> Thanks
> Zhenzhong


