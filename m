Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8CEA606A31C
	for <openvpn-devel@archiver.kernel.org>; Mon, 30 Nov 2026 08:20:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=VJpe3oS1;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=EXnRH2Pc;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=KCMcvJ8l;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=ZN8AQ5Ay
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=w3QNY4db0p/P9Ciq3INlFi1I5tREkFYTqqymkke5JaM=; b=VJpe3oS1E8mJNLsmJha36TZCGb
	+CtsvLvrh87ProN8mcAIl5PdCyROrrqp2MhMhjpHTtae2UPoJ1Gq0ISrA1+BwWX3EIGBcY9bsbhVL
	EkdVWwQKU+Jief3HYt/a7QK6ZdhtLdouU9XJZsSW+/5oUR+36yPpV8nzXH98oP+4C00w=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xXwd3-000000005cY-1Zce;
	Mon, 30 Nov 2026 08:20:53 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xXwd0-000000005c9-44Li
 for openvpn-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 08:20:50 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=LQFiewv9h251j3W6Ucax35GuPQU3QFiMdOAXaC9VmO4=; b=EXnRH2Pc6fT3aaPTLi1GgPeEpe
 3ROCuE6AKMPoQNMk/nrXJLJCoxEjxXg+CMS2aWrmWBN4+3yePG3rIRWDTGT87i7JeJgABt7r1y2H5
 wHnvriBYdcj1Ni/kktpIU78YYboFAG+9tyLQ2GHzj1I6YYOtrnK6hxtmQKXcNqQeCj10=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=LQFiewv9h251j3W6Ucax35GuPQU3QFiMdOAXaC9VmO4=; b=KCMcvJ8lgSWfk86qLHlPkzGR/x
 vJivHVd/Ut6yiMDNsR1vyn1+Fjn8IyNcEbUK3/eCuOArVD+wX6ky2Z0UW0kjf6Tub25fxHZR+z326
 VySrsrYNu4H6TG5Lhf+TJoJCcADUkSuFO3XrHUw4gfg/R4/r48ma9kP0nV0/A8EpQD5Q=;
Received: from mail-wm1-f50.google.com ([209.85.128.50])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xXwcW-000000002zQ-1PU2 for openvpn-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 08:20:50 +0000
Received: by mail-wm1-f50.google.com with SMTP id
 5b1f17b1804b1-4bb61185057so64058465e9.1
 for <openvpn-devel@lists.sourceforge.net>;
 Mon, 30 Nov 2026 00:20:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796026814; x=1796631614; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=LQFiewv9h251j3W6Ucax35GuPQU3QFiMdOAXaC9VmO4=;
 b=ZN8AQ5AyhUKoA6wIVjVBELr08OwLCsHY65/A95V4jqWuMJzlfja/+fUoWB8tumEpsg
 hd7Yh162XoKTC4LavRX01wZrF5e2y5MsssveZWm+irpRCbtvRRn3c6Ebr/rr/ofmlEst
 dUSXEiOPG6VNPQs5IckMAerAzIcX6PRtys3C653cG1I3kQaTMYwJptW0NEnTg5YWv+ee
 my2dwFYnhdylG8Y4r5fOTOZa/YTBbB5WYF1PnJ97OAIiVmmoma1HQr0yUdLR0H3e9d4E
 /IkrXhCI2tvHes4T6X2tojA8ee9iQoVAf1aTRtAvx9XDOXbICuW9knbq4wYvgZvNOx9T
 6kLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796026814; x=1796631614;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=LQFiewv9h251j3W6Ucax35GuPQU3QFiMdOAXaC9VmO4=;
 b=xwoOKyc6l8KSxjalDqYjRpX5yszoOe4n5ryAz3A8e12py2Agn9W5aY29u1isMdSqPY
 9nhVbjhKH5eYx12eyTQxYzGBpKgXn2XcRJ4ZQ4tuVBzcXv1RNwzIlues9v8ltxXFcXom
 fsL3tjb2mceUooLLyfdijOFu98J2WylQH6rvc9rQAUTFu/wZLCK4samQrlkOVNTTtUzO
 nl7a0Unwx/PiOkqqmtpBxTRZ+Bj9sDVwO2E8U60MjaHzByLKxCGmyasRjW9yD4+MgxLG
 aOq9CFcXw/2da5Z+6HqCf+1yQ2hDmh23SuG0W33a5MBF/9YLblGoxHnc2JhjyLnl1dA/
 hzVQ==
X-Gm-Message-State: APuU4Z/Dx/QUGSzwvPH2QydZnVp/kUtqGPQDBdzE91UCyiZiXDZ/DebV
 gAQeaf5jCNvv3v2vJBXTKQolTUtdnBeG5IKJTg/JwmCAKgQwikv9ncVx+SxKgJd0dxmeJFlXM45
 wg/9Y/j5AytfM2uDhft8ILerBFvm8v10TURfJlfrtew4bpZZ5Iowp3bWns6OaA5uMPVV+UmRR3G
 5LLpxvxg==
X-Gm-Gg: AZFdTZd1zm3a6tigIKcyCQCSBGl4P1xuGjVeRY95h2KeDGb+oACssOIWBxmH+YHLiMJ
 5kx1SnSrSnzEvPpkbbuS65SFJqHeYN8ETrSWc0nm8++/MVh6o8vRWqYXa3uijx5Z0uJE1owGa9y
 SkDMCJSEe3DZQ/RgnPV/7Pb8btcoGSQZBLCQkn9tDMJNK9m1Lt2Z6ZHOxD5Go3C1/jLmrNoF3Z3
 oxo2z/rKXCM/0kF2GcglFEOC6NTEZH86ieFbEqV8QjeAs3ziyDHYJJyys+QyEDC4ceelm87ET9q
 8CsszPjKha9EhlRG44FTk2KVyHQ7N8nrbuzFmfWlDijhXafJa3aJOJs8b18cFOLneV/ALfyfZcb
 yniPOd4mYl/rsVww+24DyVTtj3ru/k95U/QVI0hmmeGTdnr0FdqEXv/zSM3AsvBvqnnhDhbXnnb
 IvEdmKaZ3NQ4GFx4Lwv1AZ8lPfZzIsZlaksuuTijFvJ4LzYqkYpXpRUE3Oa112ZfIYUsXvUF0d8
 nkZK4ot4wac2WeMxWmjanHZmtw9cxFmshiU79YmXvdfz/2zSaV/f+kPe1OMBBxcuombQpzKVEpC
 T32LC+pRPCODhKOZTJSZgh28vQA3xxL9S++PUZIPwXLKKqYZIDhxmZ3xKNMlQYpTkxwIc7rB19W
 0WFZ7WQu+p9niBmRQJiL0Ae/eRD+bpEEBmmI7lWUjEsTOoJjoRudwYIF+P+5tW/ppHWTdtqVvJy
 fZiwwBsgz25iRtZfs=
X-Received: by 2002:a05:600c:4e02:b0:4bb:8636:dd7d with SMTP id
 5b1f17b1804b1-4bb88817f77mr638663815e9.24.1796026813620; 
 Mon, 30 Nov 2026 00:20:13 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb90655f5asm633359495e9.1.2026.11.30.00.20.13
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 00:20:13 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Mon, 30 Nov 2026 08:20:11 +0000
To: Arne Schwabe <arne-openvpn@rfc2549.org>,
 Frank Lichtenheld <frank@lichtenheld.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: Ib65ceb898d23777663c32241156d597918a24ffb
X-Gerrit-Change-Number: 2114
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2114?usp=email>
X-Gerrit-Commit: 2a56543c2044db9d604ba289a1a528f8ced24c55
In-Reply-To: <gerrit.1793747232000.Ib65ceb898d23777663c32241156d597918a24ffb@gerrit.openvpn.net>
References: <gerrit.1793747232000.Ib65ceb898d23777663c32241156d597918a24ffb@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzkzNzQ3MjMyMDAwLkliNjVjZWI4OThkMjM3Nzc2NjNjMzIyNDExNTZkNTk3OTE4YTI0ZmZiQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <1a1ba12f9435da8fdac8e522345aaeeab858e5bc-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xXwcW-000000002zQ-1PU2
Subject: [Openvpn-devel] [S] Change in openvpn[master]: openvpnserv: don't
 stop if the next pipe instance cannot be created
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Gert Doering \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: gert@greenie.muc.de, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net, frank@lichtenheld.com,
 heiko@ist.eigentlich.net
Cc: "Gert Doering \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============1070737707248402382=="
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID,
	WEIRD_PORT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============1070737707248402382==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="8VM/Nn2xvT8="; charset=UTF-8

--8VM/Nn2xvT8=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Gert Doering has uploaded a new patch set (#2) to the change originally cre=
ated by Heiko Hund=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2114?usp=
=3Demail )

The following approvals got outdated and were removed:
Code-Rev=
iew+2 by Frank Lichtenheld


Change subject: openvpnserv: don't stop if the=
 next pipe instance cannot be created
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E

openvpnserv: don't stop if the next pipe instance=
 cannot be created

If creating the next client pipe instance failed, the s=
ervice stopped=2E

Drop the client and keep listening on the current instan=
ce instead=2E
Handing it to a worker would leave no instance to listen on=
=2E

Change-Id: Ib65ceb898d23777663c32241156d597918a24ffb
Signed-off-by: He=
iko Hund <heiko@ist=2Eeigentlich=2Enet>
Acked-by: Frank Lichtenheld <frank@=
lichtenheld=2Ecom>
Gerrit URL: https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2=
114
Message-Id: <20261129185742=2E26723-1-gert@greenie=2Emuc=2Ede>
URL: htt=
ps://www=2Email-archive=2Ecom/openvpn-devel@lists=2Esourceforge=2Enet/msg42=
164=2Ehtml
Signed-off-by: Gert Doering <gert@greenie=2Emuc=2Ede>
---
M src/=
openvpnserv/interactive=2Ec
1 file changed, 10 insertions(+), 0 deletions(-=
)


  git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/14/2=
114/2

diff --git a/src/openvpnserv/interactive=2Ec b/src/openvpnserv/inter=
active=2Ec
index 662b4e6=2E=2E3df7ef7 100644
--- a/src/openvpnserv/interact=
ive=2Ec
+++ b/src/openvpnserv/interactive=2Ec
@@ -4303,6 +4303,16 @@
      =
   {
             /* Client connected, spawn a worker thread for it */
    =
         HANDLE next_pipe =3D CreateClientPipeInstance();
+            if (=
next_pipe =3D=3D INVALID_HANDLE_VALUE)
+            {
+                /*
+=
                 * Drop the client and keep listening on this instance=2E H=
anding
+                 * it over would leave no instance to listen on=2E
=
+                 */
+                DisconnectNamedPipe(pipe);
+         =
       ResetOverlapped(&overlapped);
+                continue;
+          =
  }
 
             /* Avoid exceeding WaitForMultipleObjects MAXIMUM_WAIT_O=
BJECTS */
             if (handle_count + 1 > MAXIMUM_WAIT_OBJECTS)

-- 
To=
 view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2114?usp=3Demail
To=
 unsubscribe, or for help writing mail filters, visit https://gerrit=2Eopen=
vpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: newpatchset
Gerrit-Proj=
ect: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: Ib65ceb898d23777663c32=
241156d597918a24ffb
Gerrit-Change-Number: 2114
Gerrit-PatchSet: 2
Gerrit-Ow=
ner: Heiko Hund <heiko@ist=2Eeigentlich=2Enet>
Gerrit-Reviewer: Arne Schwab=
e <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Frank Lichtenheld <frank@li=
chtenheld=2Ecom>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforg=
e=2Enet>

--8VM/Nn2xvT8=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Gert Doering <str=
ong>uploaded patch set #2</strong> to the change originally created by Heik=
o Hund=2E</p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2114?=
usp=3Demail">View Change</a></p><p>The following approvals got outdated and=
 were removed:
Code-Review+2 by Frank Lichtenheld</p><pre class=3D"blocks" =
style=3D"font-family: monospace,monospace; white-space: pre-wrap;">openvpns=
erv: don&#39;t stop if the next pipe instance cannot be created<br><br>If c=
reating the next client pipe instance failed, the service stopped=2E<br><br=
>Drop the client and keep listening on the current instance instead=2E<br>H=
anding it to a worker would leave no instance to listen on=2E<br><br>Change=
-Id: Ib65ceb898d23777663c32241156d597918a24ffb<br>Signed-off-by: Heiko Hund=
 &lt;heiko@ist=2Eeigentlich=2Enet&gt;<br>Acked-by: Frank Lichtenheld &lt;fr=
ank@lichtenheld=2Ecom&gt;<br>Gerrit URL: https://gerrit=2Eopenvpn=2Enet/c/o=
penvpn/+/2114<br>Message-Id: &lt;20261129185742=2E26723-1-gert@greenie=2Emu=
c=2Ede&gt;<br>URL: https://www=2Email-archive=2Ecom/openvpn-devel@lists=2Es=
ourceforge=2Enet/msg42164=2Ehtml<br>Signed-off-by: Gert Doering &lt;gert@gr=
eenie=2Emuc=2Ede&gt;<br>---<br>M src/openvpnserv/interactive=2Ec<br>1 file =
changed, 10 insertions(+), 0 deletions(-)<br><br></pre><pre class=3D"blocks=
" style=3D"font-family: monospace,monospace; white-space: pre-wrap;">git pu=
ll ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/14/2114/2</pre><=
pre style=3D"font-family: monospace,monospace; white-space: pre-wrap;"><spa=
n>diff --git a/src/openvpnserv/interactive=2Ec b/src/openvpnserv/interactiv=
e=2Ec</span><br><span>index 662b4e6=2E=2E3df7ef7 100644</span><br><span>---=
 a/src/openvpnserv/interactive=2Ec</span><br><span>+++ b/src/openvpnserv/in=
teractive=2Ec</span><br><span>@@ -4303,6 +4303,16 @@</span><br><span>      =
   {</span><br><span>             /* Client connected, spawn a worker threa=
d for it */</span><br><span>             HANDLE next_pipe =3D CreateClientP=
ipeInstance();</span><br><span style=3D"color: hsl(120, 100%, 40%);">+     =
       if (next_pipe =3D=3D INVALID_HANDLE_VALUE)</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+            {</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+                /*</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+                 * Drop the client and keep listenin=
g on this instance=2E Handing</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+                 * it over would leave no instance to listen on=
=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);">+                =
 */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+                =
DisconnectNamedPipe(pipe);</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+                ResetOverlapped(&amp;overlapped);</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+                continue;</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+            }</span><br><span> <=
/span><br><span>             /* Avoid exceeding WaitForMultipleObjects MAXI=
MUM_WAIT_OBJECTS */</span><br><span>             if (handle_count + 1 &gt; =
MAXIMUM_WAIT_OBJECTS)</span><br></pre><p>To view, visit <a href=3D"https://=
gerrit=2Eopenvpn=2Enet/c/openvpn/+/2114?usp=3Demail">change 2114</a>=2E To =
unsubscribe, or for help writing mail filters, visit <a href=3D"https://ger=
rit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><div itemscope=
 itemtype=3D"http://schema=2Eorg/EmailMessage"><div itemscope itemprop=3D"a=
ction" itemtype=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D"url" h=
ref=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2114?usp=3Demail"/><meta =
itemprop=3D"name" content=3D"View Change"/></div></div>

<div style=3D"disp=
lay:none"> Gerrit-MessageType: newpatchset </div>
<div style=3D"display:non=
e"> Gerrit-Project: openvpn </div>
<div style=3D"display:none"> Gerrit-Bran=
ch: master </div>
<div style=3D"display:none"> Gerrit-Change-Id: Ib65ceb898=
d23777663c32241156d597918a24ffb </div>
<div style=3D"display:none"> Gerrit-=
Change-Number: 2114 </div>
<div style=3D"display:none"> Gerrit-PatchSet: 2 =
</div>
<div style=3D"display:none"> Gerrit-Owner: Heiko Hund &lt;heiko@ist=
=2Eeigentlich=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer=
: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"disp=
lay:none"> Gerrit-Reviewer: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&g=
t; </div>
<div style=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn=
-devel@lists=2Esourceforge=2Enet&gt; </div>

</body></html>
--8VM/Nn2xvT8=--


--===============1070737707248402382==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============1070737707248402382==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============1070737707248402382==--

