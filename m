Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F5A0606A31A
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 16:58:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=ovhcloud.com header.i=@ovhcloud.com header.a=rsa-sha256 header.s=mailout header.b=Zrg2cNmO
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYRAp-0000mc-Ps; Tue, 01 Dec 2026 11:57:47 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <guillaume.vincke@ovhcloud.com>)
 id 1xYRAo-0000m7-Aj
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 11:57:46 -0500
Received: from 1.mo15.mail-out.ovh.net ([5.135.90.178])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <guillaume.vincke@ovhcloud.com>)
 id 1xYRAm-0001Tz-9t
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 11:57:46 -0500
Received: from DAGFR11EX3.OVH.local (unknown [10.110.43.113])
 by mo15.mail-out.ovh.net (Postfix) with ESMTPS id 4jf6Wb3tTpz3wlr;
 Tue,  1 Dec 2026 16:57:31 +0000 (UTC)
Received: from [10.15.146.202] (109.190.254.61) by DAGFR11EX3.OVH.local
 (172.16.2.113) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 1 Dec
 2026 17:57:30 +0100
Message-ID: <4a4c66db-9863-4aec-a77e-475bceb74c0d@ovhcloud.com>
Date: Tue, 1 Dec 2026 17:57:15 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 2/2] iotests: Add coverage for x-debug-query-nbd-client
 QMP command
To: <eblake@redhat.com>
CC: <qemu-devel@nongnu.org>, <qemu-block@nongnu.org>, Vladimir
 Sementsov-Ogievskiy <vsementsov@yandex-team.ru>, Kevin Wolf
 <kwolf@redhat.com>, Hanna Reitz <hreitz@redhat.com>, Markus Armbruster
 <armbru@redhat.com>
References: <20261130111327.178850-1-guillaume.vincke@ovhcloud.com>
 <20261130111327.178850-3-guillaume.vincke@ovhcloud.com>
 <aw7ic1JFB_UcOj2u@redhat.com>
Content-Language: en-US
From: guillaume vincke <guillaume.vincke@ovhcloud.com>
In-Reply-To: <aw7ic1JFB_UcOj2u@redhat.com>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: CAS4.OVH.local (172.16.1.4) To DAGFR11EX3.OVH.local
 (172.16.2.113)
X-OVH-CORPLIMIT-SKIP: true
x-ovh-tracer-id: 18193416596790460856
X-VR-SPAMSTATE: OK
X-VR-SPAMSCORE: -100
X-VR-SPAMCAUSE: dmFkZTEdyo6HYEUVychu/EE7SJJsH1vE2wbiXa3cQaEvo9u+W0zys68HQsYJtzcLZIsqTmnO2sNQ3RMpoLAjMS49QNvupdDt3jDcqq9RaXT6N29GuSZWE+YYEKbhn7DoyUz/va8PNlbCpUiymvpCjTCtIU8xP2m6WuB6/cWpLXDTLbJDJgzDH5jKEBFkEDBULnLCiuh+C9hJxD6byBuSw8w9T5EbmWMPpgbZJW78X1bzGnhv0oUh1DIapJhfTEBzU96g85+dc0a54ieL6YVSyydJ/kvQPFKwC3nN2nioW+tJiscXyQMo40XFnXb8kFiCDYNAM/tMoFLUXRJODL7LsvlFRYVwEHOaeNaPCW+JeHj82MXRJrk8LWfnzmXQgEUP67RCqrsR8oWvOXirwRLiaokdqqnHTr1ztsppDA/9fTnVPsrhnsbSx88DQZCJNtp4LuYtCWq+ioJFE1ScPEDETUI6syogUru35CpBRqVzYyMjSTiPad+w3mODCQfBr82ZOE6MWCrSts5VVntapoY/M2o034KaFwxjup2V5VL5uWAIWhoNBMmNabgPVqi6ZRBFLsICk0vBoyEo8duWroh/uqYha4L1+mPWCJcbeoQ8LF6KbturW+NRd5wGDflFe68qcdpxf9Qw2qAJ2W1NhRtVoS+IMrfSlGTq8ySIEL2a0PZiZxuePw
DKIM-Signature: a=rsa-sha256; bh=5tcEMaeurN5mLAxQlyiwMNeYfuIVQULIkRCjhY9UkX4=; 
 c=relaxed/relaxed; d=ovhcloud.com; h=From; s=mailout;
 t=1796144252; v=1; 
 b=Zrg2cNmOYQSCRwhA1OlmUVEtBjbM6W8Y0osZjJrTH4CFnJlAOScDwAl8eL7+fsPlAELE+4Fi
 NzCSsEt/sFp/6CjDYs4ocRNvCnvEb5T+98cnoTWRtnApogSaVDMRgd8Ftuh77pz8W2qO3pvZwEN
 bVbs19w6M3zVs3ciDUqpL7v8=
Received-SPF: pass client-ip=5.135.90.178;
 envelope-from=guillaume.vincke@ovhcloud.com; helo=1.mo15.mail-out.ovh.net
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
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

On 12/1/26 16:39, Eric Blake wrote:
> On Mon, Nov 30, 2026 at 12:13:27PM +0100, Guillaume Vincke wrote:
>> Check that running it on a nonexistent or non-nbd node fails. Also
>> check each state reached when the server restarts.
>>
>> Running x-qemu-io on a bare node would drain its temporary
>> BlockBackend, which blocks until the request completes and hides
>> connecting-wait. We force the I/O to go through a device to avoid this
>> issue.
>>
>> Signed-off-by: Guillaume Vincke <guillaume.vincke@ovhcloud.com>
>> ---
>>   tests/qemu-iotests/tests/nbd-client-query     | 73 +++++++++++++++++++
>>   tests/qemu-iotests/tests/nbd-client-query.out | 13 ++++
>>   2 files changed, 86 insertions(+)
>>   create mode 100755 tests/qemu-iotests/tests/nbd-client-query
>>   create mode 100644 tests/qemu-iotests/tests/nbd-client-query.out
> 
>> +++ b/tests/qemu-iotests/tests/nbd-client-query.out
>> @@ -0,0 +1,13 @@
>> +{"error": {"class": "GenericError", "desc": "Node 'nbd0' not found"}}
>> +{"error": {"class": "GenericError", "desc": "Node 'null0' is not an NBD client"}}
>> +Start NBD server
>> +{"return": {"connector": {"state": "idle"}, "state": "connected"}}
>> +Kill NBD server
>> +{"return": {}}
>> +{"return": {"connector": {"state": "running"}, "state": "connecting-wait"}}
>> +{"return": {"connector": {"state": "running"}, "state": "connecting-nowait"}}
>> +Start NBD server
>> +{"return": {"connector": {"state": "parked"}, "state": "connecting-nowait"}}
>> +{"return": {}}
>> +{"return": {"connector": {"state": "idle"}, "state": "connected"}}
>> +Kill NBD server
>> --
> 
> I tried to think of a reliable way to show a client in the "quit"
> state, but am not coming up with anything easy. If I understand, that
> state exists in the small window between when the client has stopped
> transmission (such as if we just did a yank on the client) but the
> socket still hasn't been cleaned up.  So the set of states that you
> did manage to test is reasonable.

Once we reach the quit state, it does not go away. Even once the socket
is cleaned up.
Using QMP yank will move the client to the quit state. I can add that
step in v4 if you want.
Can I keep your Reviewed-by with that extra step?

> 
> Reviewed-by: Eric Blake <eblake@redhat.com>
> 


