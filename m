Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7008606A33E
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 18:34:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bqrGtLtg;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZZtdvwHA
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYp9N-0001Gv-J4; Wed, 02 Dec 2026 13:33:53 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xYp9K-0001GU-AA
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 13:33:50 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xYp9I-0000SZ-Bt
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 13:33:50 -0500
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B2I5tfd1442726
 for <qemu-devel@nongnu.org>; Wed, 2 Dec 2026 18:33:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 62wxcfoQDcMk4+E/XX/ZwnjPffzycIu+n4FsaVNXEkg=; b=bqrGtLtgdeui2KOI
 /w12PCk1QL8293207+r0lX2y2UNhglm5tz6ZbvoPpn+eAuS2yF8rC0aFOuD0Fuly
 QyZAXOM1ttNLHBkEjlvMOT4U4cE0ZK5mQVhEkInlettdnvsedGUB5Smq0aSNxCHu
 YE1Uj2UCLy2IoEjAcqGbCIaJXf8lj9WO7/uvkJN84cF+SOoNNfxDIK9UaktPp5XR
 vhA8zVKrS1BsdXQnA87N6qaWl/6aae1zwcqH1WVW92fT8w3dy37V/lFjpZFuV1At
 KS6j5mytyQbQJimVue/EdNazLdzMES8ZAkRQBF9bDo6cZxfbsEcbxifTi1I15sq4
 tPhgWQ==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com
 [209.85.222.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jahwjsv0x-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 18:33:45 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id
 af79cd13be357-93f32050e72so2960602485a.1
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 10:33:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796236424; x=1796841224; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:from:references
 :cc:to:content-language:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=62wxcfoQDcMk4+E/XX/ZwnjPffzycIu+n4FsaVNXEkg=;
 b=ZZtdvwHADi/f27tEz8tyih01J7SaVb3XTdSRUN3uI9j1W/th9CN5TSZ/s3qv//zkRv
 0O/yCqVJBqOiZaINYRr5w7DgxltU1SNq/6vXbLugEAuke1RjGIOjPr+s+3ur2HwXaNea
 YLcOAMZym2si8S3WsObWKpiuwl4y2AwDUxMONS4JBTrqU6bLTGch3ahXog0djvHWZpjh
 Oc9tqpTPdp6r1TnwGHcBPtyGIMBmWY64fOT6rSQqhzDnLaQdshpkb4TmCzIujeZX02Gm
 fzxdooDnft74DLUu3/R3b9C7PWw8unuxf4OY9joHGu5pg13Q5V/K6gRxIP6DuB8fpPE8
 sU0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796236424; x=1796841224;
 h=content-transfer-encoding:content-type:in-reply-to:from:references
 :cc:to:content-language:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=62wxcfoQDcMk4+E/XX/ZwnjPffzycIu+n4FsaVNXEkg=;
 b=0+ZX7xaSZ8GzivG02LFXBdPAs0g75TNZcxuQBgF536SOp8OImyEakUKg/+NQ2ISg4W
 TVgB1PDtg1zToVA0ckJ0nxhfKfvqcTjr1UHJbp78PoecWgf+n3t18Josjy46A/H9X8v/
 xz9StWr0vMFnLTnQQWUNuAwkDzLugyj6j3ZJ51RLWk3WBxT8IkwRxUTUqp7mCIe8Z6IG
 DzuyOT93qrFL8SCwO0tFnhurxH/LOIQZOooDfxdVORmBrTV/U2PCSwUO94ZonHEh6ICL
 7Go93tvivDJF2BRKzdmpj9OYkhp/pwD8hU63sbWPgr80oe9nlf9QUZl595NkdoYUCx4R
 FD7A==
X-Forwarded-Encrypted: i=1;
 AL+hErFBzWVBnAwzyfQKnd0/k+AdA08a+nuujJRH03DBax0l9hGlW3/Z6niNtVS9yMROALdhWpHujLhv8z6m@nongnu.org
X-Gm-Message-State: APuU4Z9xQddG51iaLJIwjiaY3geTZta6/HEBooieisKwH1ww3ryYm5d8
 0J++GbMu2nMrKXE4a1kGv/vz8sfeni+oJ8/RBsCRYiuPirqRQVq0VFmRUsivaJtmLWKzCq85BAc
 IM3m3UJlMMXrH7/3Dwtk27o6lKzFn0y0ejotCsiU7BBx3iBd9qPnIRT84kg==
X-Gm-Gg: AZFdTZePTqyJ1rM6Ob//1Z9iTPD2rRgESmvsjeSzckGlk6Axcahw7ri0w/IiBPIXgzr
 iOSo9CH2eCNo+Aau8oypJeTXcA+UG2XlmWToz/mS4oMwvIh/rhjMFigdU5bblW6HocmNKFrGDyw
 pMeC9tvWpGItogpArrVj4GDLWOmmGE4mL2F8KHGkvMVow8ZBL1WhBtwHJ5DSpe5cayMe3ZGLr9q
 mLwaMU6+eeEmkm9dsCKGDDAGZvSV9FIuzol2K4oz6ydDmG9FYFgtJtIcaYOLfRNhOcZ0TUAELRk
 Z2huWjbfrHnZl4hL4I+MlWi24tn/aG8KeDcB2T4tTUG/fqRZ6M2KmFd09gkaTpj5drMYkZhQ92s
 VLLwikog0MXmGgruYore5opMdCUBFhh48lU+w7dT6hqqjEV+ygvGTljHJEVcYIjkiQ6atP0C/TY
 ts/CBLSw==
X-Received: by 2002:a05:620a:4551:b0:944:d7b:e7a with SMTP id
 af79cd13be357-949baa0ce68mr7441348085a.52.1796236424134; 
 Wed, 02 Dec 2026 10:33:44 -0800 (PST)
X-Received: by 2002:a05:620a:4551:b0:944:d7b:e7a with SMTP id
 af79cd13be357-949baa0ce68mr7441342085a.52.1796236423557; 
 Wed, 02 Dec 2026 10:33:43 -0800 (PST)
Received: from [192.168.69.201] (pmd666.hd.free.fr. [82.67.153.177])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab65cb41f4sm76629137f8f.7.2026.12.02.10.33.42
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 02 Dec 2026 10:33:42 -0800 (PST)
Message-ID: <ca697fca-d278-473f-af49-73cb566773fa@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 19:33:41 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] libvhost-user: honor the offset of
 VHOST_USER_GET_CONFIG
Content-Language: en-US
To: Stefano Garzarella <sgarzare@redhat.com>,
 Changyuan Lyu <changyuanl@google.com>
Cc: mst@redhat.com, qemu-devel@nongnu.org, vhost-user@lists.linux.dev
References: <aw6rCnYaXneeFjaX@sgarzare-redhat>
 <20261201151024.544854-1-changyuanl@google.com>
 <aw_h2AFpqwAiuQZ8@sgarzare-redhat>
From: =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
In-Reply-To: <aw_h2AFpqwAiuQZ8@sgarzare-redhat>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: Eyr9EZS4eD0Ai7sSBRxfNpV3v-rB0ony
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA3MyBTYWx0ZWRfX0z1vukZtOJtW
 jtt9QVM3BuX+3UmmFZN3nP/dbZBmOagir6Ni4sJ+tHvbx1DIDsiwrp1V9oLYC1f7FO1FTTQiP5s
 3qNETu+I3lOxxZf7lvikcgGO2lHnP0I=
X-Proofpoint-GUID: Eyr9EZS4eD0Ai7sSBRxfNpV3v-rB0ony
X-Authority-Analysis: v=2.4 cv=JLuuIMKb c=1 sm=1 tr=0 ts=6b106489 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=nz36NW0qrpeEijYxj/H2Ew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=1XWaLZrsAAAA:8 a=20KFwNOVAAAA:8 a=1kQLPPrkOrxAA28YJyUA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA3MyBTYWx0ZWRfX2pbJwad37kSK
 cGUENjUbRD35i/BYrzR9uPRVc+N4+lslp9iWP22/sQGCQT5wdh7bsUpZKmeBBl77CfPsVRnqhW9
 gIyJFSs6eskA3/ZLVQcjFIWtqjlTs6EdevoWHmWy0BquWRGMKPA4g42jzDliNl8IcEhFUSRCbVt
 bgH6DH31DtrDjRZDrSa4yiMQP2bbq/Gx+PEdfFTGM9CsWPBUAm3cri2CWBqssSFfknGUlo4mrXc
 jjumAPCBeb/d15FEEzoUIV5nUuOn1eKAR3UUcB4fiRvyQewXO9kbVZbsEZ1EFI59BQqL6v9F1wR
 98gif5+CVCTuR+p3byPlr2OhueXBRNrr0kqUqCTSGHO3aJ90id+FsTC8TwmyQ5CamsPJ4pf+Iip
 5iOzR3R+vXXYUE5jwMMO2d3i6+BYC5YHIDlxe4slAhQX+i2+B+qRPjgUhNOTE2VxXNAXP3aFypm
 qL1NyvivFzFkGvv7rQw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_04,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 priorityscore=1501 suspectscore=0 malwarescore=0
 lowpriorityscore=0 impostorscore=0 bulkscore=0 phishscore=0 clxscore=1015
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020073
Received-SPF: pass client-ip=205.220.168.131;
 envelope-from=philmd@oss.qualcomm.com; helo=mx0a-0031df01.pphosted.com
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2/12/26 10:16, Stefano Garzarella wrote:
> On Tue, Dec 01, 2026 at 07:10:24AM -0800, Changyuan Lyu wrote:
>> In the vhost-user specification, the payload of VHOST_USER_GET_CONFIG
>> carries an offset into the config space of the virtio device, an access
>> size in bytes, and a byte array of that size with the contents of the
>> config space (see "Virtio device config space" in
>> docs/interop/vhost-user.rst). So a front-end may read any part of the
>> config space.
>>
>> vu_get_config() hands the payload buffer and the size of the request to
>> the get_config() callback of the device, and ignores the offset. The
>> callback takes no offset and fills in the config space from its start,
>> so the reply always carries the first bytes of the config space,
>> whatever offset the front-end asked for.
>>
>> QEMU does not notice, because it always reads the whole config space
>> from offset 0. A front-end that forwards each config space access of
>> the guest driver gets wrong data for every access at a non-zero offset.
>> For example, with a vhost-user-blk export of qemu-storage-daemon, a
>> Linux guest gets the low bytes of the capacity in place of num_queues
>> and fails to probe the device:
>>
>>  virtio_blk virtio0: MQ advertised but zero queues reported
>>  virtio_blk virtio0: probe with driver virtio_blk failed with error -22
>>
>> Ask the callback for the config space up to the end of the requested
>> range, and move the range to the start of the reply. This keeps the
>> callback as it is, so no device has to change. Reply with an error, a
>> zero-length payload as the specification says, if the range does not
>> fit in VHOST_USER_MAX_CONFIG_SIZE. The callbacks already reject a
>> length beyond the end of their config space.
>>
>> Fixes: 0bc24d831e49 ("contrib/libvhost-user: enable virtio config 
>> space messages")
>> Signed-off-by: Changyuan Lyu <changyuanl@google.com>
>> ---
>> Changes in v2:
>> - Separate the get_config callback check from the offset/size bounds 
>> check
>>  and unify the error path with goto err (Stefano).
>> ---
>> subprojects/libvhost-user/libvhost-user.c | 33 ++++++++++++++++++-----
>> subprojects/libvhost-user/libvhost-user.h |  2 +-
>> 2 files changed, 28 insertions(+), 7 deletions(-)
> 
> Reviewed-by: Stefano Garzarella <sgarzare@redhat.com>

Is this a fix we want in the next 11.2 release?

