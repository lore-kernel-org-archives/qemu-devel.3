Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12817606A31C
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 16:31:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=RWdEFxlC
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xY4I2-0004ys-N4; Mon, 30 Nov 2026 11:31:44 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <farman@linux.ibm.com>)
 id 1xY4Ht-0004yR-T6; Mon, 30 Nov 2026 11:31:35 -0500
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <farman@linux.ibm.com>)
 id 1xY4Hr-0007fl-GM; Mon, 30 Nov 2026 11:31:33 -0500
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6AUG4aFG3588421; Mon, 30 Nov 2026 16:31:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=n0zNjV
 ra0E77tmp3pjk/blw2BNiDvFQ4wxqjEZki6KM=; b=RWdEFxlCW9JuvKzU69/VNx
 9ygIWWi6nuKMLgUFhSCll6h9fThAVJRAnCDmSefDUk84cAxkOLSMfmCyexkMOaTI
 3VijWLdgPhK/fw0SJ8Z2s3INAtypvV3nFCU3a3oZ5aZDzJkSYknkQboWCA5BfLIR
 Pz7yP316mTT/wrB4Z8OydOy1VB09crKLjuB2kTQqh2Tn1u3Y5jBIZCjMM8Nq+pkQ
 Y6+jfyy6Y/w044cRDcTablrO7nFiAKSgjE11i1uBTlPLfvr6CKvAiWiJ6XHCepH4
 ByCOp4I9b2SMrzVXK0Cp79wmGNHsyb9TpVG/FRLN32R9iq2kVnUJIztkguZYxEvg
 ==
Received: from ppma13.dal12v.mail.ibm.com
 (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4j7pp5rqnt-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Mon, 30 Nov 2026 16:31:20 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
 by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id
 6AUFnGW93263602; Mon, 30 Nov 2026 16:31:20 GMT
Received: from smtprelay05.dal12v.mail.ibm.com ([172.16.1.7])
 by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4j8bggddpq-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 30 Nov 2026 16:31:20 +0000 (GMT)
Received: from smtpav02.wdc07v.mail.ibm.com (smtpav02.wdc07v.mail.ibm.com
 [10.39.53.229])
 by smtprelay05.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 6AUGVIZb8716974
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 30 Nov 2026 16:31:19 GMT
Received: from smtpav02.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id D70565805D;
 Mon, 30 Nov 2026 16:31:18 +0000 (GMT)
Received: from smtpav02.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id A7B3F5805E;
 Mon, 30 Nov 2026 16:31:17 +0000 (GMT)
Received: from [9.61.155.81] (unknown [9.61.155.81])
 by smtpav02.wdc07v.mail.ibm.com (Postfix) with ESMTP;
 Mon, 30 Nov 2026 16:31:17 +0000 (GMT)
Message-ID: <e4762a8c-91ce-490c-9e88-512550c4549b@linux.ibm.com>
Date: Mon, 30 Nov 2026 11:31:17 -0500
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH for 11.2] backends/iommufd: Delete FD during backend
 cleanup
To: "Duan, Zhenzhong" <zhenzhong.duan@intel.com>,
 "Liu, Yi L" <yi.l.liu@intel.com>, Eric Auger <eric.auger@redhat.com>
Cc: "qemu-devel@nongnu.org" <qemu-devel@nongnu.org>,
 "qemu-s390x@nongnu.org" <qemu-s390x@nongnu.org>,
 Matthew Rosato <mjrosato@linux.ibm.com>,
 Omar Elghoul <oelghoul@linux.ibm.com>
References: <20261113134335.2451039-1-farman@linux.ibm.com>
 <65204740-1995-4a14-b803-35dad498af97@linux.ibm.com>
 <IA3PR11MB91367BB9464D88D270CCFC2492452@IA3PR11MB9136.namprd11.prod.outlook.com>
 <IA3PR11MB91369A336DD62E830F0B7FF592452@IA3PR11MB9136.namprd11.prod.outlook.com>
Content-Language: en-US
From: Eric Farman <farman@linux.ibm.com>
Autocrypt: addr=farman@linux.ibm.com; keydata=
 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
 y8m0x6unNti2MZIUMy0m2gcE
In-Reply-To: <IA3PR11MB91369A336DD62E830F0B7FF592452@IA3PR11MB9136.namprd11.prod.outlook.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-GUID: N66boHDqeAmI6zHFAW-OXSXmpVxG4n7d
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA2NCBTYWx0ZWRfX/LY3aq0idhF8
 /xQtDkeec2paqmv0QjHhC7cJAOboSbKxOJKa9H87gf5JReIrTNewzSK6wipU35QxC8BdoKAPi+Q
 4HJ5C54czW2bb+kCWXuAU6tu5sUdZ7g=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA2NCBTYWx0ZWRfXxOhEM+sSGyps
 qSFq2+hkOVboL6cv9t2W4mEzhquJ26wAwZZR3AKiW9kVYDFeCZ/VdJcOd+io2a/Pjsu62V05HOo
 vQQqYLdg4pXCMV0LIMBtA11NrI5n7Qsl9Gg/awmGxBsZY1tWhYqonKVCCtK5fWldc9zXMyeVKT/
 cIYL0HgqTWt69D0sl6HeQvGiPNtXXRJriIxB379yV4V8j7SUylPKcVdsFRqd0kd4xFOykM5N8zE
 ZCeYRCfTNNaQsvUo2KcwyQJrWbI636x9PFcwUN6AlpVdFeiap1pZCc3s8RGeQhlsiDSG8mhGsct
 1bU6zLk3scA4sWteVVgHtneJq6oLb+dpQMt8I10qVOqQ9U+fRx8rc3owh5qbnHSTjSu+YONVqbh
 +r5qnYnMdE/ZG4t92OHOHQAP7d4x9zokzdwQlbxsD5JPWmYjvEF7xZDf6jsLJhsGvaRtXKVIaFm
 s1uno4sLA6rE1WCnHRg==
X-Authority-Analysis: v=2.4 cv=Ae8kjHXG c=1 sm=1 tr=0 ts=6b0da4d8 cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=U7nrCbtTmkRpXpFmAIza:22 a=VwQbUJbxAAAA:8
 a=VnNF1IyMAAAA:8 a=QyXUC8HyAAAA:8 a=zhvyuhnjEpK27SuyglcA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: N66boHDqeAmI6zHFAW-OXSXmpVxG4n7d
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 adultscore=0 spamscore=0 malwarescore=0 phishscore=0
 lowpriorityscore=0 bulkscore=0 priorityscore=1501 impostorscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300064
Received-SPF: pass client-ip=148.163.156.1; envelope-from=farman@linux.ibm.com;
 helo=mx0a-001b2d01.pphosted.com
X-Spam_score_int: -26
X-Spam_score: -2.7
X-Spam_bar: --
X-Spam_report: (-2.7 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_MSPIKE_H4=0.001, RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_NONE=0.001,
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



On 11/23/26 2:27 AM, Duan, Zhenzhong wrote:
> 
> 
>> -----Original Message-----
>> From: Duan, Zhenzhong
>> Subject: RE: [PATCH for 11.2] backends/iommufd: Delete FD during backend
>> cleanup
>>
>>
>>
>>> -----Original Message-----
>>> From: Eric Farman <farman@linux.ibm.com>
>>> Subject: Re: [PATCH for 11.2] backends/iommufd: Delete FD during backend
>>> cleanup
>>>
>>> Ping?
>>>
>>> Would like this to get fixed for 11.2, as it fixes the regression
>>> mentioned here:
>>>
>>> https://lore.kernel.org/qemu-devel/133cca35-7ff1-4010-9ad9-
>>> 4b3e32ed3e17@linux.ibm.com/
>>
>> The code change looks good.
>>
>> Fixes: 2a3f0a59bd64 ("vfio/iommufd: preserve descriptors")

(How did I miss that, oops.)

>> Link: https://lore.kernel.org/qemu-devel/133cca35-7ff1-4010-9ad9-
>> 4b3e32ed3e17@linux.ibm.com/
>>
>> Reviewed-by: Zhenzhong Duan <zhenzhong.duan@intel.com>
>>
>> Thanks
>> Zhenzhong
>>
>>>
>>> On 11/13/26 8:43 AM, Eric Farman wrote:
>>>> Commit de8002534892 ("migration/cpr: forbid saving duplicate CprFds into
>>>> hash table") added enforcement that the hash of file descriptors be
>>>> stored under a unique key, and will reject duplicates in the table.
>>>> When using a device with an iommufd backend, performing an unplug
>>>> and replug presents the following messages and subsequent hang as
>>>> reported by the host kernel:
>>>>
>>>>     virtqemud[1172]: internal error: unable to execute QEMU command
>>>>       'object- add': cpr fd 'iommufd0' id 0 is already registered
>>>>     virtqemud[1172]: internal error: unable to execute QEMU command
>>>>       'closefd': File descriptor named 'iommufd' not found
>>>>     kernel: mlx5_vfio_pci 0004:00:00.0: No device request channel
>>>>       registered, blocked until released by user
>>>>
>>>> What is missing is the cleanup of the iommufd fd upon the unplug,
>>>> such that a re-plug is able to create a new connection with a new fd.
>>>> Add this to the iommufd_backend_prepare_delete() routine once the
>>>> user count drops to zero, to allow subsequent (re)plugs to succeed.
>>>>
>>>> Signed-off-by: Eric Farman <farman@linux.ibm.com>
>>>> ---
>>>>    backends/iommufd.c | 3 +++
>>>>    1 file changed, 3 insertions(+)
>>>>
>>>> diff --git a/backends/iommufd.c b/backends/iommufd.c
>>>> index ecf4caee1a8..bb3219767f0 100644
>>>> --- a/backends/iommufd.c
>>>> +++ b/backends/iommufd.c
>>>> @@ -72,6 +72,9 @@ static bool
>>> iommufd_backend_prepare_delete(UserCreatable *uc, Error **errp)
>>>>                       object_get_canonical_path_component(OBJECT(uc)),
>> be-
>>>> users);
>>>>            return false;
>>>>        }
>>>> +    if (!be->owned) {
>>>> +        cpr_delete_fd(iommufd_fd_name(be), 0);
> 
> Oh, I find I missed one thing, if we should delete cpr entry
> when not owned, should we also take responsibility to close
> iommufd fd when destroy this iommufd instance?

(Sorry for the delay, been on holiday here.)

Ah, perhaps yes. I'll get a v2 tested up and sent today. Thanks!

> 
> 
>>>> +    }
>>>>        return true;
>>>>    }
>>>>
> 


